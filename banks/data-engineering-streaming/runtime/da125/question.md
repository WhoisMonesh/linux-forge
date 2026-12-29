# [Staging Promotion Blocker] dbt Analytics SQL Model: acct (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: acct (dbt)** (`DA125`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/acct.sql`
- **Validation check:** Expects **`raw.acct_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/acct.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
