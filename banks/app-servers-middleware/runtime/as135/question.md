# [Post-Deploy Regression] Gunicorn WSGI Worker: checkout (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: checkout (gunicorn)** (`AS135`).

- **Host / File:** `/etc/gunicorn.d/checkout.py`
- **Expected baseline:** **`8635`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/checkout.py` without replacing the entire file with a stub.
- Restore **`8635`** and confirm the configuration parses cleanly.
