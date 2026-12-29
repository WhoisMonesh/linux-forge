# [Change Request] Build Ansible Inventory for US-EAST

Production change ticket **CR-6717** requires bringing **`Build Ansible Inventory for US-EAST`** back into baseline compliance.

- **Target config:** `/opt/ansible/inventories/us-east/hosts.ini`
- **Required state:** Must enforce **`[us-east_web]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/inventories/us-east/hosts.ini` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
