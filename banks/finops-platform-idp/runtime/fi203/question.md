# [Post-Deploy Regression] Karpenter NodePool: cart (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: cart (karpenter)** (`FI203`).

- **Host / File:** `/opt/idp/karpenter/cart.yaml`
- **Expected baseline:** **`name: pool-cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/cart.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-cart`** and confirm the configuration parses cleanly.
