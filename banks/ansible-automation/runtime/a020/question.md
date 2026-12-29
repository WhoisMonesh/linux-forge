# [SEV-2 Alert] Build Ansible Inventory for EDGE-FRA

Automated health checks flagged **Build Ansible Inventory for EDGE-FRA** (`A020`) after a routine config audit.

- **Affected file:** `/opt/ansible/inventories/edge-fra/hosts.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`[edge-fra_web]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/inventories/edge-fra/hosts.ini` and remediate the faulty directive so **`[edge-fra_web]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
