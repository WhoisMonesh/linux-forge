# [SEV-2 Alert] ClickHouse Table DDL: exp (ch)

Automated health checks flagged **ClickHouse Table DDL: exp (ch)** (`DA220`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/exp.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`exp_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/exp.sql` and remediate the faulty directive so **`exp_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
