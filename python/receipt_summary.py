"""Stream receipts and summarize net sales by product and currency."""

import argparse
import json
import sys
from dataclasses import dataclass
from pathlib import Path


BUFFER_BYTES = 128 * 1024


@dataclass(slots=True)
class Totals:
    name: str | None
    units: int = 0
    revenue_cents: int = 0


def load_catalog(path):
    with path.open("rb", buffering=BUFFER_BYTES) as source:
        return {product["id"]: product["name"] for product in map(json.loads, source)}


def summarize(path, catalog, *, join_at_end):
    sales = {}
    with path.open("rb", buffering=BUFFER_BYTES) as source:
        for receipt in map(json.loads, source):
            currency = receipt["currency"]
            items = receipt["items"]
            if not items:
                continue

            currency_totals = sales.get(currency)
            if currency_totals is None:
                currency_totals = sales[currency] = {}

            for item in items:
                product_id = item["product_id"]
                name = None if join_at_end else catalog[product_id]
                totals = currency_totals.get(product_id)
                if totals is None:
                    totals = currency_totals[product_id] = Totals(name)
                totals.units += item["quantity"]
                totals.revenue_cents += item["line_total_cents"]
    return sales


def write_summary(catalog, sales):
    rows = [
        (product_id, currency, total.name if total.name is not None else catalog[product_id], total)
        for currency, products in sales.items()
        for product_id, total in products.items()
    ]
    rows.sort(key=lambda row: (row[0], row[1]))
    sys.stdout.write("\nProduct totals:\n")
    for _, currency, name, total in rows:
        sys.stdout.write(f"  {name} | {total.units} units | {total.revenue_cents} {currency} cents\n")
    sys.stdout.flush()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path, nargs="?", default=Path("data"))
    parser.add_argument("--join-at-end", action="store_true")
    args = parser.parse_args()

    catalog = load_catalog(args.directory / "products.jsonl")
    sales = summarize(args.directory / "receipts.jsonl", catalog, join_at_end=args.join_at_end)
    write_summary(catalog, sales)


if __name__ == "__main__":
    main()
