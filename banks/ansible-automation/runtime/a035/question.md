# [SEV-2 Alert] Ansible: Deploy Loki Log Aggregator Playbook

Automated health checks flagged **Ansible: Deploy Loki Log Aggregator Playbook** (`A035`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-loki.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`loki`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-loki.yml` and remediate the faulty directive so **`loki`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
