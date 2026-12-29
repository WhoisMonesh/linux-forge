# [Post-Deploy Regression] Kong Declarative Route: edge (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: edge (kong)** (`SE217`).

- **Host / File:** `/etc/kong/routes/edge.yaml`
- **Expected baseline:** **`name: edge-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/edge.yaml` without replacing the entire file with a stub.
- Restore **`name: edge-svc`** and confirm the configuration parses cleanly.
