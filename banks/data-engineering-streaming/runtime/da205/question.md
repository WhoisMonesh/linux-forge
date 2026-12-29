# [Post-Deploy Regression] ClickHouse Table DDL: cert (ch)

Following the latest release window, canary verification caught a regression on **ClickHouse Table DDL: cert (ch)** (`DA205`).

- **Host / File:** `/opt/data/clickhouse/cert.sql`
- **Expected baseline:** **`cert_logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/clickhouse/cert.sql` without replacing the entire file with a stub.
- Restore **`cert_logs`** and confirm the configuration parses cleanly.
