# [Post-Deploy Regression] dbt Analytics SQL Model: grpc (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: grpc (dbt)** (`DA169`).

- **Host / File:** `/opt/data/dbt/models/grpc.sql`
- **Expected baseline:** **`raw.grpc_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/grpc.sql` without replacing the entire file with a stub.
- Restore **`raw.grpc_events`** and confirm the configuration parses cleanly.
