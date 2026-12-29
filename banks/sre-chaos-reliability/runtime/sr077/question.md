# [Post-Deploy Regression] k6 Performance Script: cache (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: cache (k6)** (`SR077`).

- **Host / File:** `/opt/loadtest/k6/cache.js`
- **Expected baseline:** **`http://localhost/cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/cache.js` without replacing the entire file with a stub.
- Restore **`http://localhost/cache`** and confirm the configuration parses cleanly.
