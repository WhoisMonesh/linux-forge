# [On-Call Handoff] uWSGI App Config: email (uwsgi)

Previous on-call escalated **uWSGI App Config: email (uwsgi)** (`AS183`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/uwsgi/apps-available/email.ini`
- **Goal:** Ensure **`8683`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/uwsgi/apps-available/email.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
