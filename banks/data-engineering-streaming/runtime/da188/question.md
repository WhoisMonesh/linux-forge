# [On-Call Handoff] ClickHouse Table DDL: adm (ch)

Previous on-call escalated **ClickHouse Table DDL: adm (ch)** (`DA188`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/adm.sql`
- **Goal:** Ensure **`adm_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/adm.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
