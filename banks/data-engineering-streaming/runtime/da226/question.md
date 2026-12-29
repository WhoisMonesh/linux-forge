# [SEV-2 Alert] ClickHouse Table DDL: form (ch)

Automated health checks flagged **ClickHouse Table DDL: form (ch)** (`DA226`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/form.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`form_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/form.sql` and remediate the faulty directive so **`form_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
