# [Staging Promotion Blocker] dbt Analytics SQL Model: form (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: form (dbt)** (`DA164`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/form.sql`
- **Validation check:** Expects **`raw.form_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/form.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
