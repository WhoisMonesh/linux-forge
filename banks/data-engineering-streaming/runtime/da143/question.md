# [On-Call Handoff] dbt Analytics SQL Model: cert (dbt)

Previous on-call escalated **dbt Analytics SQL Model: cert (dbt)** (`DA143`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/dbt/models/cert.sql`
- **Goal:** Ensure **`raw.cert_events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/dbt/models/cert.sql` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
