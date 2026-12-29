# [On-Call Handoff] Idempotent Ansible Handler: reload systemd

Previous on-call escalated **Idempotent Ansible Handler: reload systemd** (`A103`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/handlers/reload_systemd.yml`
- **Goal:** Ensure **`reload systemd`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/handlers/reload_systemd.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
