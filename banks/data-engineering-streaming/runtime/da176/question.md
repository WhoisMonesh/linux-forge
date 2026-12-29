# [Change Request] dbt Analytics SQL Model: img (dbt)

Production change ticket **CR-7206** requires bringing **`dbt Analytics SQL Model: img (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/img.sql`
- **Required state:** Must enforce **`raw.img_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/img.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
