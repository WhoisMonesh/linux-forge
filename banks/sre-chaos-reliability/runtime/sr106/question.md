# [Post-Deploy Regression] k6 Performance Script: gql (k6)

Following the latest release window, canary verification caught a regression on **k6 Performance Script: gql (k6)** (`SR106`).

- **Host / File:** `/opt/loadtest/k6/gql.js`
- **Expected baseline:** **`http://localhost/gql`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/loadtest/k6/gql.js` without replacing the entire file with a stub.
- Restore **`http://localhost/gql`** and confirm the configuration parses cleanly.
