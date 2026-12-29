# [SEV-2 Alert] ClickHouse Table DDL: log (ch)

Automated health checks flagged **ClickHouse Table DDL: log (ch)** (`DA244`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/log.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`log_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/log.sql` and remediate the faulty directive so **`log_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
