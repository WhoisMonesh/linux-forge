# [Staging Promotion Blocker] Gunicorn WSGI Worker: booking (gunicorn)

Release automation paused promotion for **Gunicorn WSGI Worker: booking (gunicorn)** (`AS130`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/gunicorn.d/booking.py`
- **Validation check:** Expects **`8630`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/gunicorn.d/booking.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
