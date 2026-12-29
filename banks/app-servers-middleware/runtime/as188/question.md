# [SEV-2 Alert] uWSGI App Config: files (uwsgi)

Automated health checks flagged **uWSGI App Config: files (uwsgi)** (`AS188`) after a routine config audit.

- **Affected file:** `/etc/uwsgi/apps-available/files.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`8688`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/uwsgi/apps-available/files.ini` and remediate the faulty directive so **`8688`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
