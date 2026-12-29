# [Staging Promotion Blocker] uWSGI App Config: docs (uwsgi)

Release automation paused promotion for **uWSGI App Config: docs (uwsgi)** (`AS181`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/docs.ini`
- **Validation check:** Expects **`8681`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/docs.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
