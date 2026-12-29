# [SEV-2 Alert] Ansible: Deploy TLS Cert & Key Playbook

Automated health checks flagged **Ansible: Deploy TLS Cert & Key Playbook** (`A055`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/deploy-tls.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`openssl`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/deploy-tls.yml` and remediate the faulty directive so **`openssl`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
