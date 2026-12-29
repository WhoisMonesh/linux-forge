# [SEV-2 Alert] Gunicorn WSGI Worker: chat (gunicorn)

Automated health checks flagged **Gunicorn WSGI Worker: chat (gunicorn)** (`AS134`) after a routine config audit.

- **Affected file:** `/etc/gunicorn.d/chat.py`
- **Symptom:** Service compliance verification failed because the expected setting **`8634`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/gunicorn.d/chat.py` and remediate the faulty directive so **`8634`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
