# [Post-Deploy Regression] OIDC Client Spec: auth (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: auth (oidc)** (`IA193`).

- **Host / File:** `/etc/keycloak/clients/auth.json`
- **Expected baseline:** **`auth-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/auth.json` without replacing the entire file with a stub.
- Restore **`auth-app`** and confirm the configuration parses cleanly.
