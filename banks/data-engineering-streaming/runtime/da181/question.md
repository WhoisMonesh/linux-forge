# [Staging Promotion Blocker] dbt Analytics SQL Model: kiosk (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: kiosk (dbt)** (`DA181`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/kiosk.sql`
- **Validation check:** Expects **`raw.kiosk_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/kiosk.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
