# [On-Call Handoff] ClickHouse Table DDL: core (ch)

Previous on-call escalated **ClickHouse Table DDL: core (ch)** (`DA210`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/core.sql`
- **Goal:** Ensure **`core_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/core.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
