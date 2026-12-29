# [Staging Promotion Blocker] dbt Analytics SQL Model: file (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: file (dbt)** (`DA160`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/file.sql`
- **Validation check:** Expects **`raw.file_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/file.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
