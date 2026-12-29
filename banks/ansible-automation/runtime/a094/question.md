# [On-Call Handoff] Idempotent Ansible Handler: restart docker

Previous on-call escalated **Idempotent Ansible Handler: restart docker** (`A094`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/handlers/restart_docker.yml`
- **Goal:** Ensure **`restart docker`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/handlers/restart_docker.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
