# [Change Request] dbt Analytics SQL Model: db (dbt)

Production change ticket **CR-5849** requires bringing **`dbt Analytics SQL Model: db (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/db.sql`
- **Required state:** Must enforce **`raw.db_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/db.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
