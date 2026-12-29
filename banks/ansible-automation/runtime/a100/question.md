# [Change Request] Idempotent Ansible Handler: restart cron

Production change ticket **CR-6911** requires bringing **`Idempotent Ansible Handler: restart cron`** back into baseline compliance.

- **Target config:** `/opt/ansible/handlers/restart_cron.yml`
- **Required state:** Must enforce **`restart cron`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/handlers/restart_cron.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
