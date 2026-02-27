# CST 335 – Week 7 Mini Lakehouse Architecture

## Project Overview

This project simulates a mini lakehouse architecture using local folders, CSV files, YAML metadata, and DuckDB as the query engine. The goal is to demonstrate how partitioned storage, schema evolution, and metadata governance work together to create a reliable analytics platform.

The lakehouse stores student engagement data (workshops, tutoring, LMS activity) partitioned by year and month.

---

## Folder Structure

---

## Partition Strategy

The dataset is partitioned using Hive-style folder naming:

- `year=2024`
- `month=09`, `month=10`, `month=11`

This structure allows DuckDB to automatically infer partition columns and supports efficient analytical queries that filter by time.

---

## Metadata & Governance

Two schema versions are defined:

- Version 1: Original schema (6 required columns)
- Version 2: Adds optional `delivery_mode` column

The metadata layer enforces:
- Explicit column types
- Required vs optional fields
- Strict type validation
- Controlled schema evolution

This prevents the lake from becoming a data swamp.

---

## Schema Evolution

In November, a new column `delivery_mode` was introduced.

Older partitions (September and October) do not contain this column. Using `union_by_name = true`, DuckDB reconciles mixed-schema partitions and returns NULL for missing values.

This demonstrates forward-compatible schema evolution in a lakehouse environment.

---

## Running Queries

1. Open a terminal inside the project folder.
2. Start DuckDB:

3. Run queries:

---

## AI Assistance Note

This project was developed with the assistance of AI for guidance, structure, and explanation of lakehouse architecture concepts.