# [Change Request] Idempotent Ansible Handler: restart traefik

Production change ticket **CR-6935** requires bringing **`Idempotent Ansible Handler: restart traefik`** back into baseline compliance.

- **Target config:** `/opt/ansible/handlers/restart_traefik.yml`
- **Required state:** Must enforce **`restart traefik`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/handlers/restart_traefik.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
