# [Change Request] dbt Analytics SQL Model: cdn (dbt)

Production change ticket **CR-1870** requires bringing **`dbt Analytics SQL Model: cdn (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/cdn.sql`
- **Required state:** Must enforce **`raw.cdn_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/cdn.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
