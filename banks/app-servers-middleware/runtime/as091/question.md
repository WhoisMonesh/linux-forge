# [Post-Deploy Regression] Caddy Reverse Proxy: cart (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: cart (caddy)** (`AS091`).

- **Host / File:** `/etc/caddy/sites/cart.caddy`
- **Expected baseline:** **`8591`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/cart.caddy` without replacing the entire file with a stub.
- Restore **`8591`** and confirm the configuration parses cleanly.
