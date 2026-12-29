# [Change Request] dbt Analytics SQL Model: bak (dbt)

Production change ticket **CR-8370** requires bringing **`dbt Analytics SQL Model: bak (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/bak.sql`
- **Required state:** Must enforce **`raw.bak_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/bak.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
