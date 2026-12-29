# [Staging Promotion Blocker] dbt Analytics SQL Model: cli (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: cli (dbt)** (`DA146`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/cli.sql`
- **Validation check:** Expects **`raw.cli_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/cli.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
