# [Change Request] Vault/Vars Config for Role tls_certbot

Production change ticket **CR-2604** requires bringing **`Vault/Vars Config for Role tls_certbot`** back into baseline compliance.

- **Target config:** `/opt/ansible/group_vars/tls_certbot.yml`
- **Required state:** Must enforce **`role_name: tls_certbot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/group_vars/tls_certbot.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
