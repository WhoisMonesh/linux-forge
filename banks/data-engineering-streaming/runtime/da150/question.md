# [On-Call Handoff] dbt Analytics SQL Model: cron (dbt)

Previous on-call escalated **dbt Analytics SQL Model: cron (dbt)** (`DA150`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/cron.sql`
- **Goal:** Ensure **`raw.cron_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/cron.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
