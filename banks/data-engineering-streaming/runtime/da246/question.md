# [Post-Deploy Regression] ClickHouse Table DDL: map (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: map (ch)** (`DA246`).

- **Host / File:** `/opt/data/clickhouse/map.sql`
- **Expected baseline:** **`map_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/map.sql` without replacing the entire file with a stub.
- Restore **`map_logs`** and confirm the configuration parses cleanly.
