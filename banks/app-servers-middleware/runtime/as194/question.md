# [Staging Promotion Blocker] uWSGI App Config: gateway (uwsgi)

Release automation paused promotion for **uWSGI App Config: gateway (uwsgi)** (`AS194`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/gateway.ini`
- **Validation check:** Expects **`8694`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/gateway.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
