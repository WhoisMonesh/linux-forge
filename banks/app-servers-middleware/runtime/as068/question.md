# [Post-Deploy Regression] Traefik Dynamic Router: files (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: files (traefik)** (`AS068`).

- **Host / File:** `/etc/traefik/dynamic/files.yml`
- **Expected baseline:** **`8568`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/files.yml` without replacing the entire file with a stub.
- Restore **`8568`** and confirm the configuration parses cleanly.
