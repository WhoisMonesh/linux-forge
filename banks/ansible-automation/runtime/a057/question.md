# [On-Call Handoff] Ansible: Rolling OS Security Patch Playbook

Previous on-call escalated **Ansible: Rolling OS Security Patch Playbook** (`A057`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/playbooks/patch-os.yml`
- **Goal:** Ensure **`upgrade`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/playbooks/patch-os.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
