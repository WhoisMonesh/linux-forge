# [Post-Deploy Regression] ClickHouse Table DDL: cron (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: cron (ch)** (`DA212`).

- **Host / File:** `/opt/data/clickhouse/cron.sql`
- **Expected baseline:** **`cron_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/cron.sql` without replacing the entire file with a stub.
- Restore **`cron_logs`** and confirm the configuration parses cleanly.
