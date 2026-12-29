# [Post-Deploy Regression] Gunicorn WSGI Worker: config (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: config (gunicorn)** (`AS137`).

- **Host / File:** `/etc/gunicorn.d/config.py`
- **Expected baseline:** **`8637`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/config.py` without replacing the entire file with a stub.
- Restore **`8637`** and confirm the configuration parses cleanly.
