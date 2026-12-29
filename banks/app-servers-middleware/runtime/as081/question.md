# [Post-Deploy Regression] Caddy Reverse Proxy: accounts (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: accounts (caddy)** (`AS081`).

- **Host / File:** `/etc/caddy/sites/accounts.caddy`
- **Expected baseline:** **`8581`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/accounts.caddy` without replacing the entire file with a stub.
- Restore **`8581`** and confirm the configuration parses cleanly.
