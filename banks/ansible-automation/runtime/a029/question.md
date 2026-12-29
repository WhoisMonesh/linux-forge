# [Change Request] Ansible: Install Docker Engine Playbook

Production change ticket **CR-7803** requires bringing **`Ansible: Install Docker Engine Playbook`** back into baseline compliance.

- **Target config:** `/opt/ansible/playbooks/install-docker.yml`
- **Required state:** Must enforce **`docker.io`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/ansible/playbooks/install-docker.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
