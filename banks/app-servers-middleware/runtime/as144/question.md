# [Post-Deploy Regression] Gunicorn WSGI Worker: erp (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: erp (gunicorn)** (`AS144`).

- **Host / File:** `/etc/gunicorn.d/erp.py`
- **Expected baseline:** **`8644`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/erp.py` without replacing the entire file with a stub.
- Restore **`8644`** and confirm the configuration parses cleanly.
