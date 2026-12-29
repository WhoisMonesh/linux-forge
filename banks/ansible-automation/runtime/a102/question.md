# [SEV-2 Alert] Idempotent Ansible Handler: reload ufw

Automated health checks flagged **Idempotent Ansible Handler: reload ufw** (`A102`) after a routine config audit.

- **Affected file:** `/opt/ansible/handlers/reload_ufw.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`reload ufw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/handlers/reload_ufw.yml` and remediate the faulty directive so **`reload ufw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
