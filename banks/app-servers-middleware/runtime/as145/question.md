# [Post-Deploy Regression] Gunicorn WSGI Worker: events (gunicorn)

Following the latest release window, canary verification caught a regression on **Gunicorn WSGI Worker: events (gunicorn)** (`AS145`).

- **Host / File:** `/etc/gunicorn.d/events.py`
- **Expected baseline:** **`8645`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/gunicorn.d/events.py` without replacing the entire file with a stub.
- Restore **`8645`** and confirm the configuration parses cleanly.
