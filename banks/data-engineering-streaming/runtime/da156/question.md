# [Post-Deploy Regression] dbt Analytics SQL Model: etl (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: etl (dbt)** (`DA156`).

- **Host / File:** `/opt/data/dbt/models/etl.sql`
- **Expected baseline:** **`raw.etl_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/etl.sql` without replacing the entire file with a stub.
- Restore **`raw.etl_events`** and confirm the configuration parses cleanly.
