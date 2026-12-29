# [Post-Deploy Regression] uWSGI App Config: admin (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: admin (uwsgi)** (`AS162`).

- **Host / File:** `/etc/uwsgi/apps-available/admin.ini`
- **Expected baseline:** **`8662`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/admin.ini` without replacing the entire file with a stub.
- Restore **`8662`** and confirm the configuration parses cleanly.
