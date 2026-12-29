# [Post-Deploy Regression] ClickHouse Table DDL: etl (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: etl (ch)** (`DA218`).

- **Host / File:** `/opt/data/clickhouse/etl.sql`
- **Expected baseline:** **`etl_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/etl.sql` without replacing the entire file with a stub.
- Restore **`etl_logs`** and confirm the configuration parses cleanly.
