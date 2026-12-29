# [Staging Promotion Blocker] dbt Analytics SQL Model: map (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: map (dbt)** (`DA184`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/map.sql`
- **Validation check:** Expects **`raw.map_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/map.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
