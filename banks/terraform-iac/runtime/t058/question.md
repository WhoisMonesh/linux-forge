# [On-Call Handoff] Terraform Variable: waf_enabled (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Terraform Variable: waf_enabled (bool)** (`T058`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/vars/waf_enabled.tf`
- **Goal:** Ensure **`variable "waf_enabled"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/vars/waf_enabled.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
