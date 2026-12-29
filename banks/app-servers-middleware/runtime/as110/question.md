# [Post-Deploy Regression] Caddy Reverse Proxy: flags (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: flags (caddy)** (`AS110`).

- **Host / File:** `/etc/caddy/sites/flags.caddy`
- **Expected baseline:** **`8610`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/flags.caddy` without replacing the entire file with a stub.
- Restore **`8610`** and confirm the configuration parses cleanly.
