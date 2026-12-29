# [Post-Deploy Regression] uWSGI App Config: events (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: events (uwsgi)** (`AS185`).

- **Host / File:** `/etc/uwsgi/apps-available/events.ini`
- **Expected baseline:** **`8685`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/events.ini` without replacing the entire file with a stub.
- Restore **`8685`** and confirm the configuration parses cleanly.
