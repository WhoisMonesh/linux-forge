# [Staging Promotion Blocker] dbt Analytics SQL Model: adm (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: adm (dbt)** (`DA126`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/adm.sql`
- **Validation check:** Expects **`raw.adm_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/adm.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
