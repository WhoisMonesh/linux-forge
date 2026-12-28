# Ansible: Harden OpenSSH Playbook

Compliance scan reported a policy violation on **`Ansible: Harden OpenSSH Playbook`**. A full configuration file is already staged at **`/opt/ansible/playbooks/harden-ssh.yml`**.

**Requirements:**
- Inspect the existing configuration in `/opt/ansible/playbooks/harden-ssh.yml` and remediate the misconfigured/drifted setting so that it enforces **`PermitRootLogin no`**.
- Preserve the rest of the existing file structure and verify the change before grading.
