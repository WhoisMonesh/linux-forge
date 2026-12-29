# [SEV-2 Alert] ClickHouse Table DDL: bill (ch)

Automated health checks flagged **ClickHouse Table DDL: bill (ch)** (`DA197`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/bill.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`bill_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/bill.sql` and remediate the faulty directive so **`bill_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
