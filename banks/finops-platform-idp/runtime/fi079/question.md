# [Post-Deploy Regression] Crossplane Resource Claim: cart (xplane)

Following the latest release window, canary verification caught a regression on **Crossplane Resource Claim: cart (xplane)** (`FI079`).

- **Host / File:** `/opt/idp/crossplane/cart.yaml`
- **Expected baseline:** **`name: cart-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/crossplane/cart.yaml` without replacing the entire file with a stub.
- Restore **`name: cart-db`** and confirm the configuration parses cleanly.
