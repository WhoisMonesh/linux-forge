# [On-Call Handoff] uWSGI App Config: cart (uwsgi)

Previous on-call escalated **uWSGI App Config: cart (uwsgi)** (`AS171`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/uwsgi/apps-available/cart.ini`
- **Goal:** Ensure **`8671`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/uwsgi/apps-available/cart.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
