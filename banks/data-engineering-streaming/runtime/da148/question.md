# [Change Request] dbt Analytics SQL Model: core (dbt)

Production change ticket **CR-8847** requires bringing **`dbt Analytics SQL Model: core (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/core.sql`
- **Required state:** Must enforce **`raw.core_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/core.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
