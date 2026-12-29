# [Post-Deploy Regression] Kong Declarative Route: cron (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: cron (kong)** (`SE212`).

- **Host / File:** `/etc/kong/routes/cron.yaml`
- **Expected baseline:** **`name: cron-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/cron.yaml` without replacing the entire file with a stub.
- Restore **`name: cron-svc`** and confirm the configuration parses cleanly.
