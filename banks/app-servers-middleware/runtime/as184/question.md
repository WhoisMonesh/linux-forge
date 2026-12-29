# [On-Call Handoff] uWSGI App Config: erp (uwsgi)

Previous on-call escalated **uWSGI App Config: erp (uwsgi)** (`AS184`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/uwsgi/apps-available/erp.ini`
- **Goal:** Ensure **`8684`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/uwsgi/apps-available/erp.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
