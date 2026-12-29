# [SEV-2 Alert] Vault/Vars Config for Role k3s_server

Automated health checks flagged **Vault/Vars Config for Role k3s_server** (`A086`) after a routine config audit.

- **Affected file:** `/opt/ansible/group_vars/k3s_server.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`role_name: k3s_server`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/group_vars/k3s_server.yml` and remediate the faulty directive so **`role_name: k3s_server`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
