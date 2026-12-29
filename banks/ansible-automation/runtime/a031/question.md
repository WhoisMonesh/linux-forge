# [Change Request] Ansible: Deploy Redis Cache Playbook

Production change ticket **CR-1470** requires bringing **`Ansible: Deploy Redis Cache Playbook`** back into baseline compliance.

- **Target config:** `/opt/ansible/playbooks/install-redis.yml`
- **Required state:** Must enforce **`redis-server`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/playbooks/install-redis.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
