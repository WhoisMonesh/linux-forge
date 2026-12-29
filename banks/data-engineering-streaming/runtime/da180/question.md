# [Change Request] dbt Analytics SQL Model: key (dbt)

Production change ticket **CR-9816** requires bringing **`dbt Analytics SQL Model: key (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/key.sql`
- **Required state:** Must enforce **`raw.key_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/key.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
