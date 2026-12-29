# [Post-Deploy Regression] Traefik Dynamic Router: identity (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: identity (traefik)** (`AS080`).

- **Host / File:** `/etc/traefik/dynamic/identity.yml`
- **Expected baseline:** **`8580`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/identity.yml` without replacing the entire file with a stub.
- Restore **`8580`** and confirm the configuration parses cleanly.
