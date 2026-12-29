# [Change Request] dbt Analytics SQL Model: docs (dbt)

Production change ticket **CR-1394** requires bringing **`dbt Analytics SQL Model: docs (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/docs.sql`
- **Required state:** Must enforce **`raw.docs_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/docs.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
