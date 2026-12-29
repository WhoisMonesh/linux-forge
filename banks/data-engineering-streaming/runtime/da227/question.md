# [SEV-2 Alert] ClickHouse Table DDL: fw (ch)

Automated health checks flagged **ClickHouse Table DDL: fw (ch)** (`DA227`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/fw.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`fw_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/fw.sql` and remediate the faulty directive so **`fw_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
