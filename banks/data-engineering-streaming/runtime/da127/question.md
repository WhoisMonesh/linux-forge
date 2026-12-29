# [Post-Deploy Regression] dbt Analytics SQL Model: alert (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: alert (dbt)** (`DA127`).

- **Host / File:** `/opt/data/dbt/models/alert.sql`
- **Expected baseline:** **`raw.alert_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/alert.sql` without replacing the entire file with a stub.
- Restore **`raw.alert_events`** and confirm the configuration parses cleanly.
