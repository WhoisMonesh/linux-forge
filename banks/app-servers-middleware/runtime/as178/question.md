# [SEV-2 Alert] uWSGI App Config: crm (uwsgi)

Automated health checks flagged **uWSGI App Config: crm (uwsgi)** (`AS178`) after a routine config audit.

- **Affected file:** `/etc/uwsgi/apps-available/crm.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`8678`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/uwsgi/apps-available/crm.ini` and remediate the faulty directive so **`8678`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
