# [SEV-2 Alert] Idempotent Ansible Handler: restart loki

Automated health checks flagged **Idempotent Ansible Handler: restart loki** (`A098`) after a routine config audit.

- **Affected file:** `/opt/ansible/handlers/restart_loki.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`restart loki`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/handlers/restart_loki.yml` and remediate the faulty directive so **`restart loki`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
