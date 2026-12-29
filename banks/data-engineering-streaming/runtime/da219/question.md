# [SEV-2 Alert] ClickHouse Table DDL: evt (ch)

Automated health checks flagged **ClickHouse Table DDL: evt (ch)** (`DA219`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/evt.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`evt_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/evt.sql` and remediate the faulty directive so **`evt_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
