# [Post-Deploy Regression] dbt Analytics SQL Model: gw (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: gw (dbt)** (`DA170`).

- **Host / File:** `/opt/data/dbt/models/gw.sql`
- **Expected baseline:** **`raw.gw_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/gw.sql` without replacing the entire file with a stub.
- Restore **`raw.gw_events`** and confirm the configuration parses cleanly.
