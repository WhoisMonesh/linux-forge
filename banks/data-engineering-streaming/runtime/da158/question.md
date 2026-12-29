# [Staging Promotion Blocker] dbt Analytics SQL Model: exp (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: exp (dbt)** (`DA158`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/exp.sql`
- **Validation check:** Expects **`raw.exp_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/exp.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
