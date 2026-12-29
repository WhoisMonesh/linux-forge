# [Post-Deploy Regression] Traefik Dynamic Router: cms (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: cms (traefik)** (`AS056`).

- **Host / File:** `/etc/traefik/dynamic/cms.yml`
- **Expected baseline:** **`8556`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/cms.yml` without replacing the entire file with a stub.
- Restore **`8556`** and confirm the configuration parses cleanly.
