# [Post-Deploy Regression] Gunicorn WSGI Worker: auth (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: auth (gunicorn)** (`AS127`).

- **Host / File:** `/etc/gunicorn.d/auth.py`
- **Expected baseline:** **`8627`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/auth.py` without replacing the entire file with a stub.
- Restore **`8627`** and confirm the configuration parses cleanly.
