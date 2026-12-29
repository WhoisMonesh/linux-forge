# [Post-Deploy Regression] ClickHouse Table DDL: ing (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: ing (ch)** (`DA239`).

- **Host / File:** `/opt/data/clickhouse/ing.sql`
- **Expected baseline:** **`ing_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/ing.sql` without replacing the entire file with a stub.
- Restore **`ing_logs`** and confirm the configuration parses cleanly.
