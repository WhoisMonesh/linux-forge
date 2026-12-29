# [Staging Promotion Blocker] dbt Analytics SQL Model: gql (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: gql (dbt)** (`DA168`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/gql.sql`
- **Validation check:** Expects **`raw.gql_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/gql.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
