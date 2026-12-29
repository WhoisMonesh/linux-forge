# [Post-Deploy Regression] OIDC Client Spec: fed (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: fed (oidc)** (`IA221`).

- **Host / File:** `/etc/keycloak/clients/fed.json`
- **Expected baseline:** **`fed-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/fed.json` without replacing the entire file with a stub.
- Restore **`fed-app`** and confirm the configuration parses cleanly.
