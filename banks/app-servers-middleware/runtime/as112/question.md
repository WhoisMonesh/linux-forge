# [Post-Deploy Regression] Caddy Reverse Proxy: forum (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: forum (caddy)** (`AS112`).

- **Host / File:** `/etc/caddy/sites/forum.caddy`
- **Expected baseline:** **`8612`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/forum.caddy` without replacing the entire file with a stub.
- Restore **`8612`** and confirm the configuration parses cleanly.
