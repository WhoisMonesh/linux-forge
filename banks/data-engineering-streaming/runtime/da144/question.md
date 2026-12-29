# [Staging Promotion Blocker] dbt Analytics SQL Model: chat (dbt)

Release automation paused promotion for **dbt Analytics SQL Model: chat (dbt)** (`DA144`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/dbt/models/chat.sql`
- **Validation check:** Expects **`raw.chat_events`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/dbt/models/chat.sql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
