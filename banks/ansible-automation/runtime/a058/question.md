# [Change Request] Ansible: Disable IPv6 Kernel Playbook

Production change ticket **CR-2721** requires bringing **`Ansible: Disable IPv6 Kernel Playbook`** back into baseline compliance.

- **Target config:** `/opt/ansible/playbooks/disable-ipv6.yml`
- **Required state:** Must enforce **`disable_ipv6`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/playbooks/disable-ipv6.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
