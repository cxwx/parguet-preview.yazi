# parquet-preview.yazi

A Yazi plugin for previewing Parquet files using DuckDB.

## Requirements

- [DuckDB](https://duckdb.org/) - Install via:
  - macOS: `brew install duckdb`
  - Linux: Download from [duckdb.org](https://duckdb.org/docs/installation/)

## Installation

```bash
# Clone to your yazi plugins directory
ya pkg add cxwx/parquet-preview
```

Add to your `yazi.toml`:

```toml
[[plugin.prepend_previewers]]
url = "*.parquet"
run = "parquet-preview"

[[plugin.prepend_previewers]]
url = "*.parq"
run = "parquet-preview"

[[plugin.prepend_previewers]]
url = "*.pq"
run = "parquet-preview"
```

## Preview

The plugin displays:

- **File Info** - Number of rows and columns
- **Schema** - Column names and data types
- **First 10 Rows** - Preview of actual data

Example output:

```
Parquet File
  Rows: 1000000
  Columns: 5

Schema:
  id: BIGINT
  name: VARCHAR
  timestamp: TIMESTAMP
  value: DOUBLE
  category: VARCHAR

First 10 Rows:
  ┌─────────┬──────────┬─────────────────────┬──────────┬──────────┐
  │   id    │   name   │     timestamp       │  value   │ category │
  │ int64   │ varchar  │      timestamp      │  double  │ varchar  │
  ├─────────┼──────────┼─────────────────────┼──────────┼──────────┤
  │       1 │ Item A   │ 2024-01-15 10:30:00 │   123.45 │ A        │
  │       2 │ Item B   │ 2024-01-15 11:00:00 │   456.78 │ B        │
  └─────────┴──────────┴─────────────────────┴──────────┴──────────┘
```

## License

MIT
