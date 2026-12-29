# [Post-Deploy Regression] Gunicorn WSGI Worker: api (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: api (gunicorn)** (`AS124`).

- **Host / File:** `/etc/gunicorn.d/api.py`
- **Expected baseline:** **`8624`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/api.py` without replacing the entire file with a stub.
- Restore **`8624`** and confirm the configuration parses cleanly.
