# [Post-Deploy Regression] Caddy Reverse Proxy: finance (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: finance (caddy)** (`AS109`).

- **Host / File:** `/etc/caddy/sites/finance.caddy`
- **Expected baseline:** **`8609`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/finance.caddy` without replacing the entire file with a stub.
- Restore **`8609`** and confirm the configuration parses cleanly.
