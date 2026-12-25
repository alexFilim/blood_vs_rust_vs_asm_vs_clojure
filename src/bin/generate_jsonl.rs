use serde_json::{Value, json};
use std::error::Error;
use std::fs::{self, File};
use std::io::{BufWriter, Write};
use std::path::Path;

const PRODUCT_COUNT: u64 = 1_000;
const RECEIPT_COUNT: u64 = 100_000;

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

fn receipt(id: u64) -> Value {
    let position_count = 1 + id % 8;
    let mut total_cents = 0;
    let mut total_discount_cents = 0;

    let items: Vec<_> = (0..position_count)
        .map(|position| {
            let product_id = 1 + (id * 31 + position * 127) % PRODUCT_COUNT;
            let quantity = 1 + (id + position) % 4;
            let unit_price_cents = price_cents(product_id);
            let subtotal = unit_price_cents * quantity;
            let (discount_cents, discount_reason) = if (id + position) % 5 == 0 {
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
        "loyalty_card": (id % 3 == 0).then(|| format!("LC-{:04}", 1 + id % 700)),
        "currency": "USD",
        "items": items,
        "payment_method": if id % 4 == 0 { "cash" } else { "card" },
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
    let directory = Path::new("data/benchmark");
    fs::create_dir_all(directory)?;
    write_jsonl(
        &directory.join("products.jsonl"),
        (1..=PRODUCT_COUNT).map(product),
    )?;
    write_jsonl(
        &directory.join("receipts.jsonl"),
        (1..=RECEIPT_COUNT).map(receipt),
    )?;
    println!(
        "Generated {PRODUCT_COUNT} products and {RECEIPT_COUNT} receipts in {}",
        directory.display()
    );
    Ok(())
}
