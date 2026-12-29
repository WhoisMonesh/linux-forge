# [SEV-2 Alert] ClickHouse Table DDL: img (ch)

Automated health checks flagged **ClickHouse Table DDL: img (ch)** (`DA238`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/img.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`img_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/img.sql` and remediate the faulty directive so **`img_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
