# [On-Call Handoff] ClickHouse Table DDL: cart (ch)

Previous on-call escalated **ClickHouse Table DDL: cart (ch)** (`DA203`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/clickhouse/cart.sql`
- **Goal:** Ensure **`cart_logs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/clickhouse/cart.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
