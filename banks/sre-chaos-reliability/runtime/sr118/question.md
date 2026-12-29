# [Post-Deploy Regression] k6 Performance Script: key (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: key (k6)** (`SR118`).

- **Host / File:** `/opt/loadtest/k6/key.js`
- **Expected baseline:** **`http://localhost/key`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/key.js` without replacing the entire file with a stub.
- Restore **`http://localhost/key`** and confirm the configuration parses cleanly.
