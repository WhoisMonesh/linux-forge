# [On-Call Handoff] Ansible: Format & Mount Data Volume Playbook

Previous on-call escalated **Ansible: Format & Mount Data Volume Playbook** (`A052`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/playbooks/configure-fstab.yml`
- **Goal:** Ensure **`mount`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/playbooks/configure-fstab.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
