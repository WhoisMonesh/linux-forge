# [Post-Deploy Regression] k6 Performance Script: arch (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: arch (k6)** (`SR068`).

- **Host / File:** `/opt/loadtest/k6/arch.js`
- **Expected baseline:** **`http://localhost/arch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/arch.js` without replacing the entire file with a stub.
- Restore **`http://localhost/arch`** and confirm the configuration parses cleanly.
