# [Change Request] dbt Analytics SQL Model: bus (dbt)

Production change ticket **CR-6029** requires bringing **`dbt Analytics SQL Model: bus (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/bus.sql`
- **Required state:** Must enforce **`raw.bus_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/bus.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
