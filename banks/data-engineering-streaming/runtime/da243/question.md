# [Post-Deploy Regression] ClickHouse Table DDL: kiosk (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: kiosk (ch)** (`DA243`).

- **Host / File:** `/opt/data/clickhouse/kiosk.sql`
- **Expected baseline:** **`kiosk_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/kiosk.sql` without replacing the entire file with a stub.
- Restore **`kiosk_logs`** and confirm the configuration parses cleanly.
