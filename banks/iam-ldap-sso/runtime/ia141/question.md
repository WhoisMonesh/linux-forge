# [Post-Deploy Regression] SSSD Domain Profile: cart (sssd)

Following the latest release window, canary verification caught a regression on **SSSD Domain Profile: cart (sssd)** (`IA141`).

- **Host / File:** `/etc/sssd/conf.d/cart.conf`
- **Expected baseline:** **`[domain/cart.internal]`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/sssd/conf.d/cart.conf` without replacing the entire file with a stub.
- Restore **`[domain/cart.internal]`** and confirm the configuration parses cleanly.
