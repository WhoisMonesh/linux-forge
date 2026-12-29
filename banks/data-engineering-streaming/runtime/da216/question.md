# [SEV-2 Alert] ClickHouse Table DDL: docs (ch)

Automated health checks flagged **ClickHouse Table DDL: docs (ch)** (`DA216`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/docs.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`docs_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/docs.sql` and remediate the faulty directive so **`docs_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
