# [On-Call Handoff] dbt Analytics SQL Model: ha (dbt)

Previous on-call escalated **dbt Analytics SQL Model: ha (dbt)** (`DA171`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/ha.sql`
- **Goal:** Ensure **`raw.ha_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/ha.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
