# [Post-Deploy Regression] ClickHouse Table DDL: edge (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: edge (ch)** (`DA217`).

- **Host / File:** `/opt/data/clickhouse/edge.sql`
- **Expected baseline:** **`edge_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/edge.sql` without replacing the entire file with a stub.
- Restore **`edge_logs`** and confirm the configuration parses cleanly.
