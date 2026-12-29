# [On-Call Handoff] Ansible: Standardize UTC Timezone Playbook

Previous on-call escalated **Ansible: Standardize UTC Timezone Playbook** (`A059`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/playbooks/set-timezone.yml`
- **Goal:** Ensure **`UTC`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/playbooks/set-timezone.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
