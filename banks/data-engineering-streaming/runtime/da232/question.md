# [Post-Deploy Regression] ClickHouse Table DDL: gw (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: gw (ch)** (`DA232`).

- **Host / File:** `/opt/data/clickhouse/gw.sql`
- **Expected baseline:** **`gw_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/gw.sql` without replacing the entire file with a stub.
- Restore **`gw_logs`** and confirm the configuration parses cleanly.
