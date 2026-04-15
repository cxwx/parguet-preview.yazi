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

The plugin runs `duckdb -c "DESCRIBE SELECT * FROM file.parquet"` to display the schema (column names and types).

Example output:

```
┌─────────────┬─────────────┬─────────┬─────────┬─────────┬─────────┐
│ column_name │ column_type │  null   │   key   │ default │  extra  │
│   varchar   │   varchar   │ varchar │ varchar │ varchar │ varchar │
├─────────────┼─────────────┼─────────┼─────────┼─────────┼─────────┤
│ id          │ BIGINT      │ YES     │         │         │         │
│ name        │ VARCHAR     │ YES     │         │         │         │
│ timestamp   │ TIMESTAMP   │ YES     │         │         │         │
│ value       │ DOUBLE      │ YES     │         │         │         │
└─────────────┴─────────────┴─────────┴─────────┴─────────┴─────────┘
```

## License

MIT
