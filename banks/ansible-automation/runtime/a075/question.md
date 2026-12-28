# Vault/Vars Config for Role sudoers_mgmt

Security audit flagged a non-compliant privilege policy in `/opt/ansible/group_vars/sudoers_mgmt.yml`. A full configuration file is already staged at **`/opt/ansible/group_vars/sudoers_mgmt.yml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/ansible/group_vars/sudoers_mgmt.yml` and remediate the misconfigured/drifted setting so that it enforces **`role_name: sudoers_mgmt`**.
- Preserve the rest of the existing file structure and verify the change before grading.
