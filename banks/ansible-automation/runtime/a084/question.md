# [SEV-2 Alert] Vault/Vars Config for Role git_deploy

Automated health checks flagged **Vault/Vars Config for Role git_deploy** (`A084`) after a routine config audit.

- **Affected file:** `/opt/ansible/group_vars/git_deploy.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`role_name: git_deploy`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/group_vars/git_deploy.yml` and remediate the faulty directive so **`role_name: git_deploy`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
