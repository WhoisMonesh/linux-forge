# [SEV-2 Alert] Ansible: Automate Certbot TLS Playbook

Automated health checks flagged **Ansible: Automate Certbot TLS Playbook** (`A038`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-certbot.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`certbot`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-certbot.yml` and remediate the faulty directive so **`certbot`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
