# [Post-Deploy Regression] dbt Analytics SQL Model: batch (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: batch (dbt)** (`DA134`).

- **Host / File:** `/opt/data/dbt/models/batch.sql`
- **Expected baseline:** **`raw.batch_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/batch.sql` without replacing the entire file with a stub.
- Restore **`raw.batch_events`** and confirm the configuration parses cleanly.
