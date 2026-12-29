# [Post-Deploy Regression] Kong Declarative Route: data (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: data (kong)** (`SE213`).

- **Host / File:** `/etc/kong/routes/data.yaml`
- **Expected baseline:** **`name: data-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/data.yaml` without replacing the entire file with a stub.
- Restore **`name: data-svc`** and confirm the configuration parses cleanly.
