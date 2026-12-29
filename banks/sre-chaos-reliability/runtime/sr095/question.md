# [Post-Deploy Regression] k6 Performance Script: evt (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: evt (k6)** (`SR095`).

- **Host / File:** `/opt/loadtest/k6/evt.js`
- **Expected baseline:** **`http://localhost/evt`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/evt.js` without replacing the entire file with a stub.
- Restore **`http://localhost/evt`** and confirm the configuration parses cleanly.
