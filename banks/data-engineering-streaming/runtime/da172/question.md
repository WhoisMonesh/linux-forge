# [Change Request] dbt Analytics SQL Model: hook (dbt)

Production change ticket **CR-7840** requires bringing **`dbt Analytics SQL Model: hook (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/hook.sql`
- **Required state:** Must enforce **`raw.hook_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/hook.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
