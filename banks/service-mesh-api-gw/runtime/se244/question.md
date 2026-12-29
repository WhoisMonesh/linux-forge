# [Post-Deploy Regression] Kong Declarative Route: log (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: log (kong)** (`SE244`).

- **Host / File:** `/etc/kong/routes/log.yaml`
- **Expected baseline:** **`name: log-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/log.yaml` without replacing the entire file with a stub.
- Restore **`name: log-svc`** and confirm the configuration parses cleanly.
