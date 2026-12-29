# [Post-Deploy Regression] k6 Performance Script: cart (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: cart (k6)** (`SR079`).

- **Host / File:** `/opt/loadtest/k6/cart.js`
- **Expected baseline:** **`http://localhost/cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/cart.js` without replacing the entire file with a stub.
- Restore **`http://localhost/cart`** and confirm the configuration parses cleanly.
