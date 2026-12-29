# [Post-Deploy Regression] Caddy Reverse Proxy: config (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: config (caddy)** (`AS097`).

- **Host / File:** `/etc/caddy/sites/config.caddy`
- **Expected baseline:** **`8597`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/config.caddy` without replacing the entire file with a stub.
- Restore **`8597`** and confirm the configuration parses cleanly.
