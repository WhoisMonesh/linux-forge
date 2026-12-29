# [Change Request] Vault/Vars Config for Role prom_scrape

Production change ticket **CR-4725** requires bringing **`Vault/Vars Config for Role prom_scrape`** back into baseline compliance.

- **Target config:** `/opt/ansible/group_vars/prom_scrape.yml`
- **Required state:** Must enforce **`role_name: prom_scrape`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/group_vars/prom_scrape.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
