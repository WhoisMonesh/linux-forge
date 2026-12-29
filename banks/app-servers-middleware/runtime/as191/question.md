# [On-Call Handoff] uWSGI App Config: forms (uwsgi)

Previous on-call escalated **uWSGI App Config: forms (uwsgi)** (`AS191`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/uwsgi/apps-available/forms.ini`
- **Goal:** Ensure **`8691`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/uwsgi/apps-available/forms.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
