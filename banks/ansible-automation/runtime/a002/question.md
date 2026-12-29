# [SEV-2 Alert] Build Ansible Inventory for QA

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Build Ansible Inventory for QA** (`A002`) after a routine config audit.

- **Affected file:** `/opt/ansible/inventories/qa/hosts.ini`
- **Symptom:** Service compliance verification failed because the expected setting **`[qa_web]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/ansible/inventories/qa/hosts.ini` and remediate the faulty directive so **`[qa_web]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
