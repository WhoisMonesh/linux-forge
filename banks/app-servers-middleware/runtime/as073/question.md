# [Post-Deploy Regression] Traefik Dynamic Router: fraud (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: fraud (traefik)** (`AS073`).

- **Host / File:** `/etc/traefik/dynamic/fraud.yml`
- **Expected baseline:** **`8573`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/fraud.yml` without replacing the entire file with a stub.
- Restore **`8573`** and confirm the configuration parses cleanly.
