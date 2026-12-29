# [Change Request] Vault/Vars Config for Role ntp_chrony

Production change ticket **CR-2911** requires bringing **`Vault/Vars Config for Role ntp_chrony`** back into baseline compliance.

- **Target config:** `/opt/ansible/group_vars/ntp_chrony.yml`
- **Required state:** Must enforce **`role_name: ntp_chrony`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/group_vars/ntp_chrony.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
