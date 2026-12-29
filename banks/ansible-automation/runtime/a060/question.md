# [SEV-2 Alert] Ansible: Provision Swapfile Playbook

Automated health checks flagged **Ansible: Provision Swapfile Playbook** (`A060`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/setup-swap.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`mkswap`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/setup-swap.yml` and remediate the faulty directive so **`mkswap`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
