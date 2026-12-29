# [On-Call Handoff] dbt Analytics SQL Model: app (dbt)

Previous on-call escalated **dbt Analytics SQL Model: app (dbt)** (`DA129`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/app.sql`
- **Goal:** Ensure **`raw.app_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/app.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
