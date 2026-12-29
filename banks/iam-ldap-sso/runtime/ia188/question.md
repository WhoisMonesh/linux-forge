# [Post-Deploy Regression] OIDC Client Spec: adm (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: adm (oidc)** (`IA188`).

- **Host / File:** `/etc/keycloak/clients/adm.json`
- **Expected baseline:** **`adm-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/adm.json` without replacing the entire file with a stub.
- Restore **`adm-app`** and confirm the configuration parses cleanly.
