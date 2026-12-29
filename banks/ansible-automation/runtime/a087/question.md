# [Change Request] Vault/Vars Config for Role k3s_agent

Production change ticket **CR-9441** requires bringing **`Vault/Vars Config for Role k3s_agent`** back into baseline compliance.

- **Target config:** `/opt/ansible/group_vars/k3s_agent.yml`
- **Required state:** Must enforce **`role_name: k3s_agent`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/group_vars/k3s_agent.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
