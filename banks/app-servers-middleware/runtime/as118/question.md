# [Post-Deploy Regression] Caddy Reverse Proxy: helpdesk (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: helpdesk (caddy)** (`AS118`).

- **Host / File:** `/etc/caddy/sites/helpdesk.caddy`
- **Expected baseline:** **`8618`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/helpdesk.caddy` without replacing the entire file with a stub.
- Restore **`8618`** and confirm the configuration parses cleanly.
