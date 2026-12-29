# [Post-Deploy Regression] ClickHouse Table DDL: cdn (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: cdn (ch)** (`DA204`).

- **Host / File:** `/opt/data/clickhouse/cdn.sql`
- **Expected baseline:** **`cdn_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/cdn.sql` without replacing the entire file with a stub.
- Restore **`cdn_logs`** and confirm the configuration parses cleanly.
