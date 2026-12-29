# [Staging Promotion Blocker] Gunicorn WSGI Worker: gateway (gunicorn)

Release automation paused promotion for **Gunicorn WSGI Worker: gateway (gunicorn)** (`AS154`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/gunicorn.d/gateway.py`
- **Validation check:** Expects **`8654`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/gunicorn.d/gateway.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
