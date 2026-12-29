# [Post-Deploy Regression] Caddy Reverse Proxy: analytics (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: analytics (caddy)** (`AS083`).

- **Host / File:** `/etc/caddy/sites/analytics.caddy`
- **Expected baseline:** **`8583`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/analytics.caddy` without replacing the entire file with a stub.
- Restore **`8583`** and confirm the configuration parses cleanly.
