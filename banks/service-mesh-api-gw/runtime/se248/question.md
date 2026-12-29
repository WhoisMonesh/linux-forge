# [Post-Deploy Regression] Kong Declarative Route: meta (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: meta (kong)** (`SE248`).

- **Host / File:** `/etc/kong/routes/meta.yaml`
- **Expected baseline:** **`name: meta-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/meta.yaml` without replacing the entire file with a stub.
- Restore **`name: meta-svc`** and confirm the configuration parses cleanly.
