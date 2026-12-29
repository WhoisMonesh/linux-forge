# [Post-Deploy Regression] APISIX Upstream Spec: cart (apisix)

Following the latest release window, canary verification caught a regression on **APISIX Upstream Spec: cart (apisix)** (`SE265`).

- **Host / File:** `/etc/apisix/upstreams/cart.yaml`
- **Expected baseline:** **`id: cart-up`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/apisix/upstreams/cart.yaml` without replacing the entire file with a stub.
- Restore **`id: cart-up`** and confirm the configuration parses cleanly.
