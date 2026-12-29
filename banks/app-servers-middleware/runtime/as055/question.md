# [Post-Deploy Regression] Traefik Dynamic Router: checkout (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: checkout (traefik)** (`AS055`).

- **Host / File:** `/etc/traefik/dynamic/checkout.yml`
- **Expected baseline:** **`8555`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/checkout.yml` without replacing the entire file with a stub.
- Restore **`8555`** and confirm the configuration parses cleanly.
