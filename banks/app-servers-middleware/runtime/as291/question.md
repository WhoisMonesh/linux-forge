# [Post-Deploy Regression] Varnish Cache Backend: cart (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: cart (varnish)** (`AS291`).

- **Host / File:** `/etc/varnish/vcl.d/cart.vcl`
- **Expected baseline:** **`8791`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/cart.vcl` without replacing the entire file with a stub.
- Restore **`8791`** and confirm the configuration parses cleanly.
