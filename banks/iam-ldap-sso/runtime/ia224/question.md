# [Post-Deploy Regression] OIDC Client Spec: flag (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: flag (oidc)** (`IA224`).

- **Host / File:** `/etc/keycloak/clients/flag.json`
- **Expected baseline:** **`flag-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/flag.json` without replacing the entire file with a stub.
- Restore **`flag-app`** and confirm the configuration parses cleanly.
