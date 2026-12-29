# [SEV-2 Alert] ClickHouse Table DDL: dns (ch)

Automated health checks flagged **ClickHouse Table DDL: dns (ch)** (`DA215`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/dns.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`dns_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/dns.sql` and remediate the faulty directive so **`dns_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
