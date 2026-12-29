# [SEV-2 Alert] Ansible: Install Tmux Multiplexer Playbook

Automated health checks flagged **Ansible: Install Tmux Multiplexer Playbook** (`A041`) after a routine config audit.

- **Affected file:** `/opt/ansible/playbooks/install-tmux.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`tmux`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/playbooks/install-tmux.yml` and remediate the faulty directive so **`tmux`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
