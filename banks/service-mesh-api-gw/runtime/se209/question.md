# [Post-Deploy Regression] Kong Declarative Route: cms (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: cms (kong)** (`SE209`).

- **Host / File:** `/etc/kong/routes/cms.yaml`
- **Expected baseline:** **`name: cms-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/cms.yaml` without replacing the entire file with a stub.
- Restore **`name: cms-svc`** and confirm the configuration parses cleanly.
