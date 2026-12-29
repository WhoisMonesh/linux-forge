# [Post-Deploy Regression] Gunicorn WSGI Worker: forum (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: forum (gunicorn)** (`AS152`).

- **Host / File:** `/etc/gunicorn.d/forum.py`
- **Expected baseline:** **`8652`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/forum.py` without replacing the entire file with a stub.
- Restore **`8652`** and confirm the configuration parses cleanly.
