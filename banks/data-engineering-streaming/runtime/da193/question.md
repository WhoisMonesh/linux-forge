# [SEV-2 Alert] ClickHouse Table DDL: auth (ch)

Automated health checks flagged **ClickHouse Table DDL: auth (ch)** (`DA193`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/auth.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`auth_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/auth.sql` and remediate the faulty directive so **`auth_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
