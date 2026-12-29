# [Post-Deploy Regression] Traefik Dynamic Router: api (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: api (traefik)** (`AS044`).

- **Host / File:** `/etc/traefik/dynamic/api.yml`
- **Expected baseline:** **`8544`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/api.yml` without replacing the entire file with a stub.
- Restore **`8544`** and confirm the configuration parses cleanly.
