# [SEV-2 Alert] uWSGI App Config: config (uwsgi)

Automated health checks flagged **uWSGI App Config: config (uwsgi)** (`AS177`) after a routine config audit.

- **Affected file:** `/etc/uwsgi/apps-available/config.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`8677`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/uwsgi/apps-available/config.ini` and remediate the faulty directive so **`8677`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
