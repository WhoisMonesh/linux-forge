# [Post-Deploy Regression] OIDC Client Spec: core (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: core (oidc)** (`IA210`).

- **Host / File:** `/etc/keycloak/clients/core.json`
- **Expected baseline:** **`core-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/core.json` without replacing the entire file with a stub.
- Restore **`core-app`** and confirm the configuration parses cleanly.
