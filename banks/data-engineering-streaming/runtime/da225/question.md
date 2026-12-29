# [SEV-2 Alert] ClickHouse Table DDL: flow (ch)

Automated health checks flagged **ClickHouse Table DDL: flow (ch)** (`DA225`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/flow.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`flow_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/flow.sql` and remediate the faulty directive so **`flow_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
