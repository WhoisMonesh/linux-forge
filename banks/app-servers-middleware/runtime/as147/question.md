# [SEV-2 Alert] Gunicorn WSGI Worker: feed (gunicorn)

Automated health checks flagged **Gunicorn WSGI Worker: feed (gunicorn)** (`AS147`) after a routine config audit.

- **Affected file:** `/etc/gunicorn.d/feed.py`
- **Symptom:** Service compliance verification failed because the expected setting **`8647`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/gunicorn.d/feed.py` and remediate the faulty directive so **`8647`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
