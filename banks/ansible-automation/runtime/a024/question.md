# [On-Call Handoff] Build Ansible Inventory for EDGE-SAO

Previous on-call escalated **Build Ansible Inventory for EDGE-SAO** (`A024`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/ansible/inventories/edge-sao/hosts.ini`
- **Goal:** Ensure **`[edge-sao_web]`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/ansible/inventories/edge-sao/hosts.ini` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
