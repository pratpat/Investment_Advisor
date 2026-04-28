# Pipelines (Fabric Data Factory)

JSON exports of the Data Factory pipelines used to ingest source data into the lakehouse.

| Pipeline | Trigger | Description |
|---|---|---|
| `pl_ingest_csv_raw.json` | Manual / on-file-arrival | Copies CSVs from staging blob → `Files/raw/` |
| `pl_refresh_market_data.json` | Daily 06:00 ET | Refreshes `market_history` and `dividends` |
| `pl_run_ingest_notebook.json` | Chained after `pl_ingest_csv_raw` | Runs `01_ingest_raw_to_delta.py` |
