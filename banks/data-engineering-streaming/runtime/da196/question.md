# [SEV-2 Alert] ClickHouse Table DDL: batch (ch)

Automated health checks flagged **ClickHouse Table DDL: batch (ch)** (`DA196`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/batch.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`batch_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/batch.sql` and remediate the faulty directive so **`batch_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
