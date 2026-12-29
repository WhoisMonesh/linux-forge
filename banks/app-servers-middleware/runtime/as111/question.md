# [Post-Deploy Regression] Caddy Reverse Proxy: forms (caddy)

Following the latest release window, canary verification caught a regression on **Caddy Reverse Proxy: forms (caddy)** (`AS111`).

- **Host / File:** `/etc/caddy/sites/forms.caddy`
- **Expected baseline:** **`8611`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/caddy/sites/forms.caddy` without replacing the entire file with a stub.
- Restore **`8611`** and confirm the configuration parses cleanly.
