# [Post-Deploy Regression] dbt Analytics SQL Model: fin (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: fin (dbt)** (`DA161`).

- **Host / File:** `/opt/data/dbt/models/fin.sql`
- **Expected baseline:** **`raw.fin_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/fin.sql` without replacing the entire file with a stub.
- Restore **`raw.fin_events`** and confirm the configuration parses cleanly.
