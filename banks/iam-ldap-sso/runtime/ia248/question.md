# [Post-Deploy Regression] OIDC Client Spec: meta (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: meta (oidc)** (`IA248`).

- **Host / File:** `/etc/keycloak/clients/meta.json`
- **Expected baseline:** **`meta-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/meta.json` without replacing the entire file with a stub.
- Restore **`meta-app`** and confirm the configuration parses cleanly.
