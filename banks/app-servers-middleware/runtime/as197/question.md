# [SEV-2 Alert] uWSGI App Config: grpc (uwsgi)

Automated health checks flagged **uWSGI App Config: grpc (uwsgi)** (`AS197`) after a routine config audit.

- **Affected file:** `/etc/uwsgi/apps-available/grpc.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`8697`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/uwsgi/apps-available/grpc.ini` and remediate the faulty directive so **`8697`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
