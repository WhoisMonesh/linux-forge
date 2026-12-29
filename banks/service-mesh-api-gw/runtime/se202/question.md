# [Post-Deploy Regression] Kong Declarative Route: calc (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: calc (kong)** (`SE202`).

- **Host / File:** `/etc/kong/routes/calc.yaml`
- **Expected baseline:** **`name: calc-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/calc.yaml` without replacing the entire file with a stub.
- Restore **`name: calc-svc`** and confirm the configuration parses cleanly.
