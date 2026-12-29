# [Change Request] dbt Analytics SQL Model: dns (dbt)

Production change ticket **CR-4262** requires bringing **`dbt Analytics SQL Model: dns (dbt)`** back into baseline compliance.

- **Target config:** `/opt/data/dbt/models/dns.sql`
- **Required state:** Must enforce **`raw.dns_events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/dbt/models/dns.sql` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
