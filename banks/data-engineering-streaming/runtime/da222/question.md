# [On-Call Handoff] ClickHouse Table DDL: file (ch)

Previous on-call escalated **ClickHouse Table DDL: file (ch)** (`DA222`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/file.sql`
- **Goal:** Ensure **`file_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/file.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
