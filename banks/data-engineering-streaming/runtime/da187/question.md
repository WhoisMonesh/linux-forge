# [Post-Deploy Regression] ClickHouse Table DDL: acct (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: acct (ch)** (`DA187`).

- **Host / File:** `/opt/data/clickhouse/acct.sql`
- **Expected baseline:** **`acct_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/acct.sql` without replacing the entire file with a stub.
- Restore **`acct_logs`** and confirm the configuration parses cleanly.
