# [Staging Promotion Blocker] dbt Analytics SQL Model: iam (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: iam (dbt)** (`DA174`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/iam.sql`
- **Validation check:** Expects **`raw.iam_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/iam.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
