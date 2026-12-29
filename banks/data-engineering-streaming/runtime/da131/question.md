# [Staging Promotion Blocker] dbt Analytics SQL Model: auth (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: auth (dbt)** (`DA131`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/auth.sql`
- **Validation check:** Expects **`raw.auth_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/auth.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
