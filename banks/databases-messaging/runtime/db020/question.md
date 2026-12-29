# [On-Call Handoff] PostgreSQL Tuning: data (postgres)

Previous on-call escalated **PostgreSQL Tuning: data (postgres)** (`DB020`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postgresql/16/main/conf.d/data.conf`
- **Goal:** Ensure **`max_connections = 200`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postgresql/16/main/conf.d/data.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
