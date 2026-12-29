# [On-Call Handoff] ClickHouse Table DDL: arch (ch)

Previous on-call escalated **ClickHouse Table DDL: arch (ch)** (`DA192`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/arch.sql`
- **Goal:** Ensure **`arch_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/arch.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
