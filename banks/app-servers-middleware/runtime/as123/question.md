# [Post-Deploy Regression] Gunicorn WSGI Worker: analytics (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: analytics (gunicorn)** (`AS123`).

- **Host / File:** `/etc/gunicorn.d/analytics.py`
- **Expected baseline:** **`8623`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/analytics.py` without replacing the entire file with a stub.
- Restore **`8623`** and confirm the configuration parses cleanly.
