# [On-Call Handoff] Idempotent Ansible Handler: restart prometheus

Previous on-call escalated **Idempotent Ansible Handler: restart prometheus** (`A096`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/handlers/restart_prometheus.yml`
- **Goal:** Ensure **`restart prometheus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/handlers/restart_prometheus.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
