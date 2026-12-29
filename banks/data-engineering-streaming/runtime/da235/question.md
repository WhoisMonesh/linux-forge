# [SEV-2 Alert] ClickHouse Table DDL: hr (ch)

Automated health checks flagged **ClickHouse Table DDL: hr (ch)** (`DA235`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/hr.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`hr_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/hr.sql` and remediate the faulty directive so **`hr_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
