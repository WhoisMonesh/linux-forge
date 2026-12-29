# [Post-Deploy Regression] Traefik Dynamic Router: crm (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: crm (traefik)** (`AS058`).

- **Host / File:** `/etc/traefik/dynamic/crm.yml`
- **Expected baseline:** **`8558`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/crm.yml` without replacing the entire file with a stub.
- Restore **`8558`** and confirm the configuration parses cleanly.
