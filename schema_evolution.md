# Schema Evolution – Engagement Table

## Version 1

The original engagement schema (engagement_table.yaml) defined six required columns:

- event_id (INTEGER)
- student_id (INTEGER)
- event_type (VARCHAR)
- event_date (DATE)
- duration_minutes (INTEGER)
- campus (VARCHAR)

Data was partitioned by:
- year
- month

Strict schema enforcement was enabled:
- strict_types: true
- reject_unknown_columns: true
- allow_missing_optional_columns: false

This ensured strong validation and prevented schema drift.

---

## Version 2 – Schema Change

In Version 2 (engagement_table_v2.yaml), we introduced a new column:

- delivery_mode (VARCHAR)

This field captures whether an event was:
- In-person
- Online
- Hybrid

This represents a forward-compatible schema evolution because:

- New data includes delivery_mode.
- Older partitions (September, October) do not contain this column.
- The updated schema allows controlled evolution without breaking the lakehouse structure.

---

## Impact on Lakehouse

This change demonstrates:

- Controlled schema evolution
- Partitioned data organization (year/month)
- Metadata-driven governance
- Backward compatibility strategy

The November dataset reflects the new schema version.
