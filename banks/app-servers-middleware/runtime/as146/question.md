# [SEV-2 Alert] Gunicorn WSGI Worker: export (gunicorn)

Automated health checks flagged **Gunicorn WSGI Worker: export (gunicorn)** (`AS146`) after a routine config audit.

- **Affected file:** `/etc/gunicorn.d/export.py`
- **Symptom:** Service compliance verification failed because the expected setting **`8646`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/gunicorn.d/export.py` and remediate the faulty directive so **`8646`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
