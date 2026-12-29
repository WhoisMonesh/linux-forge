# [Staging Promotion Blocker] Gunicorn WSGI Worker: assets (gunicorn)

Release automation paused promotion for **Gunicorn WSGI Worker: assets (gunicorn)** (`AS125`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/gunicorn.d/assets.py`
- **Validation check:** Expects **`8625`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/gunicorn.d/assets.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
