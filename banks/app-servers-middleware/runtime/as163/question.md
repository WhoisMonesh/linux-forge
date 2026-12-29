# [Post-Deploy Regression] uWSGI App Config: analytics (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: analytics (uwsgi)** (`AS163`).

- **Host / File:** `/etc/uwsgi/apps-available/analytics.ini`
- **Expected baseline:** **`8663`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/analytics.ini` without replacing the entire file with a stub.
- Restore **`8663`** and confirm the configuration parses cleanly.
