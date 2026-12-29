# [Post-Deploy Regression] Traefik Dynamic Router: booking (traefik)

Following the latest release window, canary verification caught a regression on **Traefik Dynamic Router: booking (traefik)** (`AS050`).

- **Host / File:** `/etc/traefik/dynamic/booking.yml`
- **Expected baseline:** **`8550`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/traefik/dynamic/booking.yml` without replacing the entire file with a stub.
- Restore **`8550`** and confirm the configuration parses cleanly.
