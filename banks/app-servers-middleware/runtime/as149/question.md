# [Post-Deploy Regression] Gunicorn WSGI Worker: finance (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: finance (gunicorn)** (`AS149`).

- **Host / File:** `/etc/gunicorn.d/finance.py`
- **Expected baseline:** **`8649`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/finance.py` without replacing the entire file with a stub.
- Restore **`8649`** and confirm the configuration parses cleanly.
