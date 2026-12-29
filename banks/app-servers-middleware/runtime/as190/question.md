# [SEV-2 Alert] uWSGI App Config: flags (uwsgi)

Automated health checks flagged **uWSGI App Config: flags (uwsgi)** (`AS190`) after a routine config audit.

- **Affected file:** `/etc/uwsgi/apps-available/flags.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`8690`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/uwsgi/apps-available/flags.ini` and remediate the faulty directive so **`8690`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
