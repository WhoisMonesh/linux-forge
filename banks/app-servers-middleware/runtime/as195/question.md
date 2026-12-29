# [Post-Deploy Regression] uWSGI App Config: geo (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: geo (uwsgi)** (`AS195`).

- **Host / File:** `/etc/uwsgi/apps-available/geo.ini`
- **Expected baseline:** **`8695`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/geo.ini` without replacing the entire file with a stub.
- Restore **`8695`** and confirm the configuration parses cleanly.
