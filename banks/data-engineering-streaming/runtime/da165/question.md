# [On-Call Handoff] dbt Analytics SQL Model: fw (dbt)

Previous on-call escalated **dbt Analytics SQL Model: fw (dbt)** (`DA165`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/fw.sql`
- **Goal:** Ensure **`raw.fw_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/fw.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
