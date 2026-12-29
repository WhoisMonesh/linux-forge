# [SEV-2 Alert] ClickHouse Table DDL: chat (ch)

Automated health checks flagged **ClickHouse Table DDL: chat (ch)** (`DA206`) after a routine config audit.

- **Affected file:** `/opt/data/clickhouse/chat.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`chat_logs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/clickhouse/chat.sql` and remediate the faulty directive so **`chat_logs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
