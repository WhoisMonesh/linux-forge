# [Post-Deploy Regression] uWSGI App Config: dashboard (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: dashboard (uwsgi)** (`AS179`).

- **Host / File:** `/etc/uwsgi/apps-available/dashboard.ini`
- **Expected baseline:** **`8679`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/dashboard.ini` without replacing the entire file with a stub.
- Restore **`8679`** and confirm the configuration parses cleanly.
