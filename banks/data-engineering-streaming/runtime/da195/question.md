# [On-Call Handoff] ClickHouse Table DDL: bak (ch)

Previous on-call escalated **ClickHouse Table DDL: bak (ch)** (`DA195`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/bak.sql`
- **Goal:** Ensure **`bak_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/bak.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
