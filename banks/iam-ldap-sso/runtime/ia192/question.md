# [Post-Deploy Regression] OIDC Client Spec: arch (oidc)

Following the latest release window, canary verification caught a regression on **OIDC Client Spec: arch (oidc)** (`IA192`).

- **Host / File:** `/etc/keycloak/clients/arch.json`
- **Expected baseline:** **`arch-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/keycloak/clients/arch.json` without replacing the entire file with a stub.
- Restore **`arch-app`** and confirm the configuration parses cleanly.
