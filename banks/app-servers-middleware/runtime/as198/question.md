# [On-Call Handoff] uWSGI App Config: helpdesk (uwsgi)

Previous on-call escalated **uWSGI App Config: helpdesk (uwsgi)** (`AS198`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/uwsgi/apps-available/helpdesk.ini`
- **Goal:** Ensure **`8698`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/uwsgi/apps-available/helpdesk.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
