# [Post-Deploy Regression] Kong Declarative Route: arch (kong)

Following the latest release window, canary verification caught a regression on **Kong Declarative Route: arch (kong)** (`SE192`).

- **Host / File:** `/etc/kong/routes/arch.yaml`
- **Expected baseline:** **`name: arch-svc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/kong/routes/arch.yaml` without replacing the entire file with a stub.
- Restore **`name: arch-svc`** and confirm the configuration parses cleanly.
