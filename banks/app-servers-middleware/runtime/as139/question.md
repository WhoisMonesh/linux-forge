# [On-Call Handoff] Gunicorn WSGI Worker: dashboard (gunicorn)

Previous on-call escalated **Gunicorn WSGI Worker: dashboard (gunicorn)** (`AS139`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/gunicorn.d/dashboard.py`
- **Goal:** Ensure **`8639`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/gunicorn.d/dashboard.py` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
