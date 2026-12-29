# [Post-Deploy Regression] OIDC Client Spec: mail (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: mail (oidc)** (`IA245`).

- **Host / File:** `/etc/keycloak/clients/mail.json`
- **Expected baseline:** **`mail-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/mail.json` without replacing the entire file with a stub.
- Restore **`mail-app`** and confirm the configuration parses cleanly.
