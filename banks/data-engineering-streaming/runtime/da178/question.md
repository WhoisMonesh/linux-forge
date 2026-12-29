# [Change Request] dbt Analytics SQL Model: inv (dbt)

Production change ticket **CR-4658** requires bringing **`dbt Analytics SQL Model: inv (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/inv.sql`
- **Required state:** Must enforce **`raw.inv_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/inv.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
