# [Post-Deploy Regression] Caddy Reverse Proxy: auth (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: auth (caddy)** (`AS087`).

- **Host / File:** `/etc/caddy/sites/auth.caddy`
- **Expected baseline:** **`8587`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/auth.caddy` without replacing the entire file with a stub.
- Restore **`8587`** and confirm the configuration parses cleanly.
