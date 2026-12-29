# [Staging Promotion Blocker] uWSGI App Config: auth (uwsgi)

Release automation paused promotion for **uWSGI App Config: auth (uwsgi)** (`AS167`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/auth.ini`
- **Validation check:** Expects **`8667`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/auth.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
