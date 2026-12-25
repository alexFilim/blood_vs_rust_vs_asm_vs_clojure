# Receipt processing benchmark

This project compares Rust, Blood, ARM64 Assembly, Clojure, and Python on the same synthetic retail dataset. It contains 5 million products with sparse EAN-13 identifiers and 2.5 million JSONL receipts, with 15,058,535 line items and 40,000 distinct products purchased. Each receipt has 1 to 50 distinct items, with a median of 4.

Each implementation streams the receipts, aggregates units and net sales by EAN and currency, and writes a sorted summary. All implementations produced byte-for-byte identical summaries on this dataset. The benchmarks ran on an Apple M5 with 24 GiB RAM, with stdout redirected to `/dev/null` and external timing. The native implementations used optimized builds and five runs per configuration. Clojure with Malli and CPython 3.14.3 with the standard-library `json` module used three fresh processes per configuration, including startup. Peak RSS is measured per process.

Generate the dataset from the repository root with `cargo run --release --bin generate_jsonl -- --realistic-ean`. See the [Clojure run instructions](clojure/README.md) and the [Russian PDF report for the final native implementations](output/pdf/receipt-processing-report-ru.pdf).

## Join on every line item

Look up each line item's EAN in the catalog before updating totals. This is the required business algorithm when a per-item rule needs catalog attributes, such as filtering by product category before aggregation. The benchmark performs the lookup and aggregates every matched item.

| Implementation | Best time (s) | Median time (s) | Peak RSS in fastest run (MiB) | Median peak RSS (MiB) |
| --- | ---: | ---: | ---: | ---: |
| Blood | 2.785 | 2.845 | 378.4 | 378.4 |
| ARM64 Assembly | 4.333 | 4.396 | 224.1 | 224.1 |
| Rust + simd-json | 4.569 | 4.600 | 488.4 | 488.4 |
| Clojure + Malli | 18.549 | 18.673 | 1,842.7 | 1,842.7 |
| CPython 3.14 + json | 20.302 | 20.519 | 755.2 | 738.1 |

## Join after aggregation

Aggregate by EAN and currency first, then look up the product for each summary row. On this single-currency dataset, the number of catalog lookups falls from 15,058,535 to 40,000, about **376 times fewer**, or **2.6 orders of magnitude**. That reduction changes how much the join contributes to total runtime. This configuration applies when aggregation can proceed independently of catalog attributes.

| Implementation | Best time (s) | Median time (s) | Peak RSS in fastest run (MiB) | Median peak RSS (MiB) |
| --- | ---: | ---: | ---: | ---: |
| Blood | 2.504 | 2.533 | 379.3 | 379.3 |
| ARM64 Assembly | 2.643 | 2.709 | 222.8 | 222.8 |
| Rust + simd-json | 2.998 | 3.007 | 486.2 | 486.2 |
| Clojure + Malli | 18.113 | 18.386 | 1,813.6 | 1,826.3 |
| CPython 3.14 + json | 18.934 | 19.167 | 750.6 | 761.0 |

For Rust, two runs tied at 2.998 seconds to the displayed precision. The table shows the lower peak RSS of those runs. The native results in this section come from the earlier deferred-join builds. The current native entry points use the per-item join. Clojure and Python support both modes. Run `python3.14 python/receipt_summary.py data/benchmark/ean-realistic` from the repository root. Add `--join-at-end` for the deferred join.
