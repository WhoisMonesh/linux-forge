# [Post-Deploy Regression] ClickHouse Table DDL: bus (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: bus (ch)** (`DA200`).

- **Host / File:** `/opt/data/clickhouse/bus.sql`
- **Expected baseline:** **`bus_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/bus.sql` without replacing the entire file with a stub.
- Restore **`bus_logs`** and confirm the configuration parses cleanly.
