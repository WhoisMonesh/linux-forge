# [Change Request] Build Ansible Inventory for EU-WEST

Production change ticket **CR-5743** requires bringing **`Build Ansible Inventory for EU-WEST`** back into baseline compliance.

- **Target config:** `/opt/ansible/inventories/eu-west/hosts.ini`
- **Required state:** Must enforce **`[eu-west_web]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/inventories/eu-west/hosts.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
