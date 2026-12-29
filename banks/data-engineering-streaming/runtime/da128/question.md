# [Post-Deploy Regression] dbt Analytics SQL Model: api (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: api (dbt)** (`DA128`).

- **Host / File:** `/opt/data/dbt/models/api.sql`
- **Expected baseline:** **`raw.api_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/api.sql` without replacing the entire file with a stub.
- Restore **`raw.api_events`** and confirm the configuration parses cleanly.
