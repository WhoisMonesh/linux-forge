# [On-Call Handoff] dbt Analytics SQL Model: cms (dbt)

Previous on-call escalated **dbt Analytics SQL Model: cms (dbt)** (`DA147`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/cms.sql`
- **Goal:** Ensure **`raw.cms_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/cms.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
