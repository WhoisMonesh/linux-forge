# [Post-Deploy Regression] k6 Performance Script: fw (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: fw (k6)** (`SR103`).

- **Host / File:** `/opt/loadtest/k6/fw.js`
- **Expected baseline:** **`http://localhost/fw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/fw.js` without replacing the entire file with a stub.
- Restore **`http://localhost/fw`** and confirm the configuration parses cleanly.
