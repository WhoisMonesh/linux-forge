# [Post-Deploy Regression] ClickHouse Table DDL: hook (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: hook (ch)** (`DA234`).

- **Host / File:** `/opt/data/clickhouse/hook.sql`
- **Expected baseline:** **`hook_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/hook.sql` without replacing the entire file with a stub.
- Restore **`hook_logs`** and confirm the configuration parses cleanly.
