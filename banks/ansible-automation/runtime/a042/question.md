# [SEV-2 Alert] Ansible: Install JQ JSON CLI Playbook

Automated health checks flagged **Ansible: Install JQ JSON CLI Playbook** (`A042`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-jq.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`jq`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-jq.yml` and remediate the faulty directive so **`jq`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
