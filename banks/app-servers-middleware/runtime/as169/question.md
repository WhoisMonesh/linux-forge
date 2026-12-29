# [Post-Deploy Regression] uWSGI App Config: blog (uwsgi)

Following the latest release window, canary verification caught a regression on **uWSGI App Config: blog (uwsgi)** (`AS169`).

- **Host / File:** `/etc/uwsgi/apps-available/blog.ini`
- **Expected baseline:** **`8669`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/uwsgi/apps-available/blog.ini` without replacing the entire file with a stub.
- Restore **`8669`** and confirm the configuration parses cleanly.
