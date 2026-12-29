# [Post-Deploy Regression] Gunicorn WSGI Worker: data (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: data (gunicorn)** (`AS140`).

- **Host / File:** `/etc/gunicorn.d/data.py`
- **Expected baseline:** **`8640`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/data.py` without replacing the entire file with a stub.
- Restore **`8640`** and confirm the configuration parses cleanly.
