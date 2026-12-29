# [Post-Deploy Regression] k6 Performance Script: inv (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: inv (k6)** (`SR116`).

- **Host / File:** `/opt/loadtest/k6/inv.js`
- **Expected baseline:** **`http://localhost/inv`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/inv.js` without replacing the entire file with a stub.
- Restore **`http://localhost/inv`** and confirm the configuration parses cleanly.
