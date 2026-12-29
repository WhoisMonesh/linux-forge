# [On-Call Handoff] ClickHouse Table DDL: crm (ch)

Previous on-call escalated **ClickHouse Table DDL: crm (ch)** (`DA211`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/crm.sql`
- **Goal:** Ensure **`crm_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/crm.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
