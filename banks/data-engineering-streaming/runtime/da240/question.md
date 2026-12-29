# [On-Call Handoff] ClickHouse Table DDL: inv (ch)

Previous on-call escalated **ClickHouse Table DDL: inv (ch)** (`DA240`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/inv.sql`
- **Goal:** Ensure **`inv_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/inv.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
