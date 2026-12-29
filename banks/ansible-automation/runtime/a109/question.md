# [On-Call Handoff] Idempotent Ansible Handler: restart vault

Previous on-call escalated **Idempotent Ansible Handler: restart vault** (`A109`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/handlers/restart_vault.yml`
- **Goal:** Ensure **`restart vault`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/handlers/restart_vault.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
