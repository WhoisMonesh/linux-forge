# [Change Request] Idempotent Ansible Handler: restart consul

Production change ticket **CR-5174** requires bringing **`Idempotent Ansible Handler: restart consul`** back into baseline compliance.

- **Target config:** `/opt/ansible/handlers/restart_consul.yml`
- **Required state:** Must enforce **`restart consul`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/handlers/restart_consul.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
