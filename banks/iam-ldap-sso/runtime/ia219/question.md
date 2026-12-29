# [Post-Deploy Regression] OIDC Client Spec: evt (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: evt (oidc)** (`IA219`).

- **Host / File:** `/etc/keycloak/clients/evt.json`
- **Expected baseline:** **`evt-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/evt.json` without replacing the entire file with a stub.
- Restore **`evt-app`** and confirm the configuration parses cleanly.
