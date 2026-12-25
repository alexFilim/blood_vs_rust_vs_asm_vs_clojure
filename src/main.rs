use serde::Deserialize;
use std::borrow::Cow;
use std::collections::{BTreeMap, HashMap};
use std::error::Error;
use std::fs::File;
use std::io::{self, BufRead, BufReader, BufWriter, Read, Write};
use std::path::{Path, PathBuf};

const RECEIPT_BUFFER_BYTES: usize = 128 * 1024;
const SUMMARY_BUFFER_BYTES: usize = 128 * 1024;

type AppResult<T> = Result<T, Box<dyn Error>>;
type Catalog = BTreeMap<u64, String>;
type SalesByCurrency<'a> = BTreeMap<String, HashMap<u64, ProductTotals<'a>>>;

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

struct ProductTotals<'a> {
    name: &'a str,
    units: u64,
    revenue_cents: u64,
}

fn main() -> AppResult<()> {
    let directory = std::env::args_os()
        .nth(1)
        .map_or_else(|| PathBuf::from("data"), PathBuf::from);

    let products = load_catalog(&directory.join("products.jsonl"))?;
    let summary = summarize_receipts(&directory.join("receipts.jsonl"), &products)?;
    let mut output = BufWriter::with_capacity(SUMMARY_BUFFER_BYTES, io::stdout().lock());
    write_summary(&mut output, &summary)?;
    output.flush()?;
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

fn summarize_receipts<'a>(path: &Path, products: &'a Catalog) -> AppResult<SalesByCurrency<'a>> {
    let mut sales = SalesByCurrency::new();
    let reader = open_input(path)?;
    let mut buffers = simd_json::Buffers::default();
    try_for_each_jsonl_line(reader, |line, line_number| {
        let receipt: Receipt<'_> = simd_json::serde::from_slice_with_buffers(line, &mut buffers)
            .map_err(|error| format!("{}:{line_number}: {error}", path.display()))?;
        if receipt.items.is_empty() {
            return Ok(());
        }

        let totals = match sales.get_mut(receipt.currency.as_ref()) {
            Some(totals) => totals,
            None => sales.entry(receipt.currency.into_owned()).or_default(),
        };

        for item in receipt.items {
            let name = products.get(&item.product_id).ok_or_else(|| {
                format!(
                    "{}:{line_number}: unknown product_id {}",
                    path.display(),
                    item.product_id
                )
            })?;
            let total = totals.entry(item.product_id).or_insert(ProductTotals {
                name,
                units: 0,
                revenue_cents: 0,
            });
            total.units += item.quantity;
            total.revenue_cents += item.line_total_cents;
        }
        Ok(())
    })?;
    Ok(sales)
}

fn try_for_each_jsonl_line(
    mut reader: impl Read,
    mut process_line: impl FnMut(&mut [u8], usize) -> AppResult<()>,
) -> AppResult<()> {
    let mut buffer = vec![0; RECEIPT_BUFFER_BYTES];
    let mut partial_line = Vec::new();
    let mut line_number = 0;
    let mut process_next_block = || -> AppResult<Option<()>> {
        let bytes_read = reader.read(&mut buffer)?;
        let mut block = &mut buffer[..bytes_read];
        if block.is_empty() {
            if !partial_line.is_empty() {
                process_line(&mut partial_line, line_number + 1)?;
            }
            return Ok(None);
        }

        while let Some(end) = memchr::memchr(b'\n', block) {
            line_number += 1;
            let (line, rest) = block.split_at_mut(end);
            if partial_line.is_empty() {
                process_line(line, line_number)?;
            } else {
                partial_line.extend_from_slice(line);
                process_line(&mut partial_line, line_number)?;
                partial_line.clear();
            }
            block = &mut rest[1..];
        }

        // Only a line split across blocks needs a separate buffer.
        partial_line.extend_from_slice(block);
        Ok(Some(()))
    };

    std::iter::from_fn(|| process_next_block().transpose()).try_fold((), |(), result| result)
}

fn write_summary(output: &mut impl Write, by_currency: &SalesByCurrency<'_>) -> io::Result<()> {
    let mut rows = Vec::new();
    for (currency, totals) in by_currency {
        for (&product_id, total) in totals {
            rows.push((product_id, currency, total));
        }
    }
    rows.sort_unstable_by(|left, right| (left.0, left.1).cmp(&(right.0, right.1)));

    writeln!(output, "\nProduct totals:")?;
    for (_, currency, total) in rows {
        writeln!(
            output,
            "  {} | {} units | {} {currency} cents",
            total.name, total.units, total.revenue_cents
        )?;
    }
    Ok(())
}
