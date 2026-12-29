# [Staging Promotion Blocker] uWSGI App Config: export (uwsgi)

Release automation paused promotion for **uWSGI App Config: export (uwsgi)** (`AS186`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/export.ini`
- **Validation check:** Expects **`8686`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/export.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
