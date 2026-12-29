# [Staging Promotion Blocker] uWSGI App Config: booking (uwsgi)

Release automation paused promotion for **uWSGI App Config: booking (uwsgi)** (`AS170`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/booking.ini`
- **Validation check:** Expects **`8670`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/booking.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
