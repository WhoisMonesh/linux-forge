# [On-Call Handoff] ClickHouse Table DDL: data (ch)

Previous on-call escalated **ClickHouse Table DDL: data (ch)** (`DA213`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/data.sql`
- **Goal:** Ensure **`data_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/data.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
