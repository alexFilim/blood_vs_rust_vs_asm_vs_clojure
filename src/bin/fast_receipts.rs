use serde::Deserialize;
use std::collections::{BTreeMap, HashMap};
use std::error::Error;
use std::fs::File;
use std::io::{self, BufRead, BufReader, Write};

type AppResult<T> = Result<T, Box<dyn Error>>;

#[derive(Deserialize)]
struct Product {
    id: u64,
    name: String,
}

#[derive(Deserialize)]
struct Receipt<'a> {
    #[serde(borrow)]
    currency: std::borrow::Cow<'a, str>,
    items: Vec<Item>,
}

#[derive(Deserialize)]
struct Item {
    product_id: u64,
    quantity: u64,
    line_total_cents: u64,
}

#[derive(Clone, Default)]
struct Totals {
    seen: bool,
    units: u64,
    revenue_cents: u64,
}

fn main() -> AppResult<()> {
    let directory = std::env::args().nth(1).unwrap_or_else(|| "data".into());
    let products_path = format!("{directory}/products.jsonl");
    let receipts_path = format!("{directory}/receipts.jsonl");
    let products: BTreeMap<_, _> = BufReader::new(File::open(products_path)?)
        .lines()
        .map(|line| -> AppResult<_> {
            let product: Product = serde_json::from_str(&line?)?;
            Ok((product.id, product.name))
        })
        .collect::<AppResult<_>>()?;

    // Dense IDs can serve directly as array indices. Sparse IDs use a lookup table.
    let dense_ids = products.keys().copied().eq(1..=products.len() as u64);
    let slots: HashMap<_, _> = if dense_ids {
        HashMap::new()
    } else {
        products
            .keys()
            .enumerate()
            .map(|(index, &id)| (id, index))
            .collect()
    };
    let mut by_currency = BTreeMap::<String, Vec<Totals>>::new();

    let mut reader = BufReader::with_capacity(128 * 1024, File::open(&receipts_path)?);
    let mut line = Vec::new();
    let mut line_number = 0;
    while reader.read_until(b'\n', &mut line)? != 0 {
        line_number += 1;
        let receipt: Receipt<'_> = serde_json::from_slice(&line)
            .map_err(|error| format!("{receipts_path}, line {line_number}: {error}"))?;
        if !receipt.items.is_empty() {
            let totals = match by_currency.get_mut(receipt.currency.as_ref()) {
                Some(totals) => totals,
                None => by_currency
                    .entry(receipt.currency.into_owned())
                    .or_insert_with(|| vec![Totals::default(); products.len()]),
            };
            add_items(receipt.items, totals, dense_ids, &slots, line_number)?;
        }
        line.clear();
    }

    let mut output = io::stdout().lock();
    writeln!(output, "\nProduct totals:")?;
    for (index, name) in products.values().enumerate() {
        for (currency, totals) in &by_currency {
            let total = &totals[index];
            if total.seen {
                writeln!(
                    output,
                    "  {name} | {} units | {} {currency} cents",
                    total.units, total.revenue_cents
                )?;
            }
        }
    }
    Ok(())
}

fn add_items(
    items: Vec<Item>,
    totals: &mut [Totals],
    dense_ids: bool,
    slots: &HashMap<u64, usize>,
    line_number: usize,
) -> AppResult<()> {
    for item in items {
        let index = if dense_ids {
            item.product_id
                .checked_sub(1)
                .and_then(|id| usize::try_from(id).ok())
        } else {
            slots.get(&item.product_id).copied()
        };
        let total = index
            .and_then(|index| totals.get_mut(index))
            .ok_or_else(|| {
                format!(
                    "receipt line {line_number}: unknown product_id {}",
                    item.product_id
                )
            })?;
        total.seen = true;
        total.units += item.quantity;
        total.revenue_cents += item.line_total_cents;
    }
    Ok(())
}
