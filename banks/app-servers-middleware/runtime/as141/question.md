# [Staging Promotion Blocker] Gunicorn WSGI Worker: docs (gunicorn)

Release automation paused promotion for **Gunicorn WSGI Worker: docs (gunicorn)** (`AS141`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/gunicorn.d/docs.py`
- **Validation check:** Expects **`8641`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/gunicorn.d/docs.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
