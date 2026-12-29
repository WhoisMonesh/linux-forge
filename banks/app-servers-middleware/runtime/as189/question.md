# [Staging Promotion Blocker] uWSGI App Config: finance (uwsgi)

Release automation paused promotion for **uWSGI App Config: finance (uwsgi)** (`AS189`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/finance.ini`
- **Validation check:** Expects **`8689`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/finance.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
