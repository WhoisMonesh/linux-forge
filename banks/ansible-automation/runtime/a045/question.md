# [On-Call Handoff] Ansible: Onboard Deploy User Playbook

Previous on-call escalated **Ansible: Onboard Deploy User Playbook** (`A045`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/playbooks/create-deploy-user.yml`
- **Goal:** Ensure **`deployer`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/playbooks/create-deploy-user.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
