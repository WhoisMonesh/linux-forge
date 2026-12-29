# [SEV-2 Alert] Gunicorn WSGI Worker: helpdesk (gunicorn)

Automated health checks flagged **Gunicorn WSGI Worker: helpdesk (gunicorn)** (`AS158`) after a routine config audit.

- **Affected file:** `/etc/gunicorn.d/helpdesk.py`
- **Symptom:** Service compliance verification failed because the expected setting **`8658`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/gunicorn.d/helpdesk.py` and remediate the faulty directive so **`8658`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
