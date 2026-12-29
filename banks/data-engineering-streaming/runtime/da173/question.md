# [Staging Promotion Blocker] dbt Analytics SQL Model: hr (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: hr (dbt)** (`DA173`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/hr.sql`
- **Validation check:** Expects **`raw.hr_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/hr.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
