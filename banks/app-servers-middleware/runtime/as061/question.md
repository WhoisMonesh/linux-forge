# [Post-Deploy Regression] Traefik Dynamic Router: docs (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: docs (traefik)** (`AS061`).

- **Host / File:** `/etc/traefik/dynamic/docs.yml`
- **Expected baseline:** **`8561`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/docs.yml` without replacing the entire file with a stub.
- Restore **`8561`** and confirm the configuration parses cleanly.
