# [Staging Promotion Blocker] uWSGI App Config: billing (uwsgi)

Release automation paused promotion for **uWSGI App Config: billing (uwsgi)** (`AS168`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/uwsgi/apps-available/billing.ini`
- **Validation check:** Expects **`8668`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/uwsgi/apps-available/billing.ini` in place.
- Re-verify the updated file contents and ensure no stale value remains.
