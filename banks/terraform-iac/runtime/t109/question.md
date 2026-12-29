# [On-Call Handoff] TF Security Group: Internal DNS SG

Previous on-call escalated **TF Security Group: Internal DNS SG** (`T109`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/security/sg_dns_53.tf`
- **Goal:** Ensure **`from_port = 53`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/security/sg_dns_53.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
