# [Post-Deploy Regression] Kong Declarative Route: exp (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: exp (kong)** (`SE220`).

- **Host / File:** `/etc/kong/routes/exp.yaml`
- **Expected baseline:** **`name: exp-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/exp.yaml` without replacing the entire file with a stub.
- Restore **`name: exp-svc`** and confirm the configuration parses cleanly.
