# [Staging Promotion Blocker] dbt Analytics SQL Model: crm (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: crm (dbt)** (`DA149`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/crm.sql`
- **Validation check:** Expects **`raw.crm_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/crm.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
