# [Post-Deploy Regression] Kong Declarative Route: fed (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: fed (kong)** (`SE221`).

- **Host / File:** `/etc/kong/routes/fed.yaml`
- **Expected baseline:** **`name: fed-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/fed.yaml` without replacing the entire file with a stub.
- Restore **`name: fed-svc`** and confirm the configuration parses cleanly.
