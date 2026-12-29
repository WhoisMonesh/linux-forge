# [On-Call Handoff] Ansible: Automated DB Backup Playbook

Previous on-call escalated **Ansible: Automated DB Backup Playbook** (`A056`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/playbooks/backup-db.yml`
- **Goal:** Ensure **`pg_dump`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/playbooks/backup-db.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
