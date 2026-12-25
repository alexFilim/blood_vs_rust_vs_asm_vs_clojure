use serde::Deserialize;
use std::borrow::Cow;
use std::collections::{BTreeMap, HashMap};
use std::error::Error;
use std::fs::File;
use std::io::{self, BufRead, BufReader, Write};
use std::path::{Path, PathBuf};

const RECEIPT_BUFFER_BYTES: usize = 128 * 1024;

type AppResult<T> = Result<T, Box<dyn Error>>;
type Catalog = BTreeMap<u64, String>;
type SalesByCurrency = BTreeMap<String, Vec<ProductTotals>>;

#[derive(Deserialize)]
struct Product {
    id: u64,
    name: String,
}

#[derive(Deserialize)]
struct Receipt<'a> {
    #[serde(borrow)]
    currency: Cow<'a, str>,
    items: Vec<Item>,
}

#[derive(Deserialize)]
struct Item {
    product_id: u64,
    quantity: u64,
    line_total_cents: u64,
}

#[derive(Clone, Default)]
struct ProductTotals {
    was_purchased: bool,
    units: u64,
    revenue_cents: u64,
}

fn main() -> AppResult<()> {
    let directory = std::env::args_os()
        .nth(1)
        .map_or_else(|| PathBuf::from("data"), PathBuf::from);

    let products = load_catalog(&directory.join("products.jsonl"))?;
    let summary = summarize_receipts(&directory.join("receipts.jsonl"), &products)?;
    write_summary(&mut io::stdout().lock(), &products, &summary)?;
    Ok(())
}

fn open_input(path: &Path) -> io::Result<File> {
    File::open(path)
        .map_err(|error| io::Error::new(error.kind(), format!("{}: {error}", path.display())))
}

fn load_catalog(path: &Path) -> AppResult<Catalog> {
    BufReader::new(open_input(path)?)
        .lines()
        .enumerate()
        .map(|(index, line)| -> AppResult<_> {
            let product: Product = serde_json::from_str(&line?)
                .map_err(|error| format!("{}:{}: {error}", path.display(), index + 1))?;
            Ok((product.id, product.name))
        })
        .collect()
}

fn summarize_receipts(path: &Path, products: &Catalog) -> AppResult<SalesByCurrency> {
    // Dense IDs can serve directly as array indices. Sparse IDs use a lookup table.
    let dense_ids = products.keys().copied().eq(1..=products.len() as u64);
    let index_by_product_id: HashMap<_, _> = if dense_ids {
        HashMap::new()
    } else {
        products
            .keys()
            .enumerate()
            .map(|(index, &id)| (id, index))
            .collect()
    };
    let product_index = |product_id: u64| {
        if dense_ids {
            product_id
                .checked_sub(1)
                .and_then(|index| usize::try_from(index).ok())
        } else {
            index_by_product_id.get(&product_id).copied()
        }
    };

    let mut sales = SalesByCurrency::new();
    let mut reader = BufReader::with_capacity(RECEIPT_BUFFER_BYTES, open_input(path)?);
    let mut line = Vec::new();
    let mut line_number = 0;

    let mut process_next_receipt = || -> AppResult<Option<()>> {
        line_number += 1;
        let Some(receipt) = read_receipt(&mut reader, &mut line, path, line_number)? else {
            return Ok(None);
        };
        if receipt.items.is_empty() {
            return Ok(Some(()));
        }

        let totals = match sales.get_mut(receipt.currency.as_ref()) {
            Some(totals) => totals,
            None => sales
                .entry(receipt.currency.into_owned())
                .or_insert_with(|| vec![ProductTotals::default(); products.len()]),
        };

        for item in receipt.items {
            let total = product_index(item.product_id)
                .and_then(|index| totals.get_mut(index))
                .ok_or_else(|| {
                    format!(
                        "{}:{line_number}: unknown product_id {}",
                        path.display(),
                        item.product_id
                    )
                })?;
            total.was_purchased = true;
            total.units += item.quantity;
            total.revenue_cents += item.line_total_cents;
        }
        Ok(Some(()))
    };

    // from_fn expects None at EOF and Some(Err(...)) when processing fails.
    let mut receipts = std::iter::from_fn(|| process_next_receipt().transpose());
    receipts.try_fold((), |(), result| result)?;
    Ok(sales)
}

fn read_receipt<'a>(
    reader: &mut impl BufRead,
    line: &'a mut Vec<u8>,
    path: &Path,
    line_number: usize,
) -> AppResult<Option<Receipt<'a>>> {
    line.clear();
    if reader.read_until(b'\n', line)? == 0 {
        return Ok(None);
    }

    let receipt = serde_json::from_slice(line)
        .map_err(|error| format!("{}:{line_number}: {error}", path.display()))?;
    Ok(Some(receipt))
}

fn write_summary(
    output: &mut impl Write,
    products: &Catalog,
    by_currency: &SalesByCurrency,
) -> io::Result<()> {
    writeln!(output, "\nProduct totals:")?;
    for (index, name) in products.values().enumerate() {
        for (currency, totals) in by_currency {
            let total = &totals[index];
            if total.was_purchased {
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
