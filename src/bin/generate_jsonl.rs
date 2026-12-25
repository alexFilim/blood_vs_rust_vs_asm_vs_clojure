use serde_json::{Value, json};
use std::error::Error;
use std::fs::{self, File};
use std::io::{BufWriter, Write};
use std::path::Path;

const PRODUCT_COUNT: u64 = 1_000;
const RECEIPT_COUNT: u64 = 100_000;
const EAN_PRODUCT_COUNT: u64 = 5_000_000;
const EAN_RECEIPT_COUNT: u64 = 2_500_000;

fn ean13(index: u64) -> u64 {
    let body = 200_000_000_000 + index * 97;
    let mut digits = body;
    let mut sum = 0;
    for weight in [3, 1].into_iter().cycle().take(12) {
        sum += (digits % 10) * weight;
        digits /= 10;
    }
    body * 10 + (10 - sum % 10) % 10
}

fn price_cents(product_id: u64) -> u64 {
    100 + (product_id * 137) % 9_900
}

fn product(id: u64) -> Value {
    json!({
        "id": id,
        "name": format!("Product {id:04}"),
        "price": price_cents(id) as f64 / 100.0,
        "in_stock": true,
        "tags": [],
        "description": null,
    })
}

fn benchmark_product_ids(id: u64, use_ean: bool) -> impl Iterator<Item = u64> {
    let position_count = if use_ean {
        2 + (id - 1) % 5
    } else {
        1 + id % 8
    };
    (0..position_count).map(move |position| {
        if use_ean {
            // Each product appears twice overall, in a permuted catalog order.
            let receipt_index = id - 1;
            let offset = receipt_index % 5;
            let position_index = receipt_index / 5 * 20 + offset * (offset + 3) / 2 + position;
            ean13(1 + (position_index * 1_103_517) % EAN_PRODUCT_COUNT)
        } else {
            1 + (id * 31 + position * 127) % PRODUCT_COUNT
        }
    })
}

struct Random(u64);

impl Random {
    // SplitMix64 gives the generator a reproducible sequence.
    fn below(&mut self, limit: u64) -> u64 {
        self.0 = self.0.wrapping_add(0x9E37_79B9_7F4A_7C15);
        let mut value = self.0;
        value = (value ^ (value >> 30)).wrapping_mul(0xBF58_476D_1CE4_E5B9);
        value = (value ^ (value >> 27)).wrapping_mul(0x94D0_49BB_1331_11EB);
        (value ^ (value >> 31)) % limit
    }
}

fn realistic_product_ids(random: &mut Random) -> Vec<u64> {
    let position_count = match random.below(1000) {
        0..100 => 1,
        100..240 => 2,
        240..400 => 3,
        400..580 => 4,
        580..820 => 5 + random.below(4),
        820..950 => 9 + random.below(8),
        950..995 => 17 + random.below(14),
        _ => 31 + random.below(20),
    } as usize;

    let mut product_ids = Vec::with_capacity(position_count);
    while product_ids.len() < position_count {
        // Popularity tiers cover 100, 900, 9,000 and 30,000 products.
        let rank = match random.below(100) {
            0..35 => random.below(100),
            35..70 => 100 + random.below(900),
            70..92 => 1_000 + random.below(9_000),
            _ => 10_000 + random.below(30_000),
        };
        // Scatter the active products across the full catalog.
        let product_id = ean13(1 + (rank * 1_103_517) % EAN_PRODUCT_COUNT);
        if !product_ids.contains(&product_id) {
            product_ids.push(product_id);
        }
    }
    product_ids
}

fn receipt(id: u64, product_ids: impl IntoIterator<Item = u64>) -> Value {
    let mut total_cents = 0;
    let mut total_discount_cents = 0;

    let items: Vec<_> = product_ids
        .into_iter()
        .zip(0_u64..)
        .map(|(product_id, position)| {
            let quantity = 1 + (id + position) % 4;
            let unit_price_cents = price_cents(product_id);
            let subtotal = unit_price_cents * quantity;
            let (discount_cents, discount_reason) = if (id + position).is_multiple_of(5) {
                (subtotal / 10, Some("promotion"))
            } else {
                (0, None)
            };
            let line_total_cents = subtotal - discount_cents;
            total_cents += line_total_cents;
            total_discount_cents += discount_cents;

            json!({
                "product_id": product_id,
                "quantity": quantity,
                "unit_price_cents": unit_price_cents,
                "discount_cents": discount_cents,
                "discount_reason": discount_reason,
                "line_total_cents": line_total_cents,
            })
        })
        .collect();

    let seconds = (id - 1) % 86_400;
    let day = 1 + (id - 1) / 86_400;
    let hour = seconds / 3_600;
    let minute = seconds / 60 % 60;
    let second = seconds % 60;

    json!({
        "receipt_id": format!("R-{id:06}"),
        "store": {"id": "S-01", "name": "Paper & Co", "address": "42 Maple Avenue, Portland, OR"},
        "timestamp": format!("2026-12-{day:02}T{hour:02}:{minute:02}:{second:02}-08:00"),
        "register_id": 1 + id % 8,
        "loyalty_card": id.is_multiple_of(3).then(|| format!("LC-{:04}", 1 + id % 700)),
        "currency": "USD",
        "items": items,
        "payment_method": if id.is_multiple_of(4) { "cash" } else { "card" },
        "total_cents": total_cents,
        "total_discount_cents": total_discount_cents,
    })
}

fn write_jsonl(path: &Path, records: impl Iterator<Item = Value>) -> Result<(), Box<dyn Error>> {
    let mut writer = BufWriter::new(File::create(path)?);
    for record in records {
        serde_json::to_writer(&mut writer, &record)?;
        writer.write_all(b"\n")?;
    }
    writer.flush()?;
    Ok(())
}

fn main() -> Result<(), Box<dyn Error>> {
    let (directory, product_count, receipt_count, use_ean, realistic) =
        match std::env::args().nth(1).as_deref() {
            None => ("data/benchmark", PRODUCT_COUNT, RECEIPT_COUNT, false, false),
            Some("--ean") => (
                "data/benchmark/ean",
                EAN_PRODUCT_COUNT,
                EAN_RECEIPT_COUNT,
                true,
                false,
            ),
            Some("--realistic-ean") => (
                "data/benchmark/ean-realistic",
                EAN_PRODUCT_COUNT,
                EAN_RECEIPT_COUNT,
                true,
                true,
            ),
            Some(_) => return Err("Usage: generate_jsonl [--ean | --realistic-ean]".into()),
        };
    let directory = Path::new(directory);
    fs::create_dir_all(directory)?;
    let product_ids = (1..=product_count).map(|index| if use_ean { ean13(index) } else { index });
    write_jsonl(&directory.join("products.jsonl"), product_ids.map(product))?;
    let mut random = Random(42);
    write_jsonl(
        &directory.join("receipts.jsonl"),
        (1..=receipt_count).map(|id| {
            if realistic {
                receipt(id, realistic_product_ids(&mut random))
            } else {
                receipt(id, benchmark_product_ids(id, use_ean))
            }
        }),
    )?;
    println!(
        "Generated {product_count} products and {receipt_count} receipts in {}",
        directory.display()
    );
    Ok(())
}
