# [Post-Deploy Regression] Gunicorn WSGI Worker: admin (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: admin (gunicorn)** (`AS122`).

- **Host / File:** `/etc/gunicorn.d/admin.py`
- **Expected baseline:** **`8622`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/admin.py` without replacing the entire file with a stub.
- Restore **`8622`** and confirm the configuration parses cleanly.
