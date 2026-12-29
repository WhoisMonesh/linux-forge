# [Post-Deploy Regression] Istio mTLS PeerAuth: cart (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: cart (mtls)** (`SE079`).

- **Host / File:** `/opt/mesh/mtls/pa-cart.yaml`
- **Expected baseline:** **`name: cart-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-cart.yaml` without replacing the entire file with a stub.
- Restore **`name: cart-strict`** and confirm the configuration parses cleanly.
