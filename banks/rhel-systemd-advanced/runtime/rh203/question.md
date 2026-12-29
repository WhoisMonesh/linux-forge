# [Post-Deploy Regression] tmpfiles.d Cleanup Spec: cart (tmpfiles)

Following the latest release window, canary verification caught a regression on **tmpfiles.d Cleanup Spec: cart (tmpfiles)** (`RH203`).

- **Host / File:** `/etc/tmpfiles.d/cart.conf`
- **Expected baseline:** **`/run/cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/tmpfiles.d/cart.conf` without replacing the entire file with a stub.
- Restore **`/run/cart`** and confirm the configuration parses cleanly.
