# [On-Call Handoff] dbt Analytics SQL Model: boot (dbt)

Previous on-call escalated **dbt Analytics SQL Model: boot (dbt)** (`DA137`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/boot.sql`
- **Goal:** Ensure **`raw.boot_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/boot.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
