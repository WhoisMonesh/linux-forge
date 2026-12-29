# [Post-Deploy Regression] dbt Analytics SQL Model: cart (dbt)

Following the latest release window, canary verification caught a regression on **dbt Analytics SQL Model: cart (dbt)** (`DA141`).

- **Host / File:** `/opt/data/dbt/models/cart.sql`
- **Expected baseline:** **`raw.cart_events`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/dbt/models/cart.sql` without replacing the entire file with a stub.
- Restore **`raw.cart_events`** and confirm the configuration parses cleanly.
