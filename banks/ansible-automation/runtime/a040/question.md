# [SEV-2 Alert] Ansible: Install Htop Diagnostics Playbook

Automated health checks flagged **Ansible: Install Htop Diagnostics Playbook** (`A040`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-htop.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`htop`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-htop.yml` and remediate the faulty directive so **`htop`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
