# [SEV-2 Alert] Ansible: Configure Fail2ban Intrusion Playbook

Automated health checks flagged **Ansible: Configure Fail2ban Intrusion Playbook** (`A036`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-fail2ban.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`fail2ban`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-fail2ban.yml` and remediate the faulty directive so **`fail2ban`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
