# [Post-Deploy Regression] OIDC Client Spec: bus (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: bus (oidc)** (`IA200`).

- **Host / File:** `/etc/keycloak/clients/bus.json`
- **Expected baseline:** **`bus-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/bus.json` without replacing the entire file with a stub.
- Restore **`bus-app`** and confirm the configuration parses cleanly.
