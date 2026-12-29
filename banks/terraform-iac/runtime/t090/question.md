# [On-Call Handoff] TF Security Group: HTTP Redirect Security Group

Previous on-call escalated **TF Security Group: HTTP Redirect Security Group** (`T090`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/security/sg_http_redirect.tf`
- **Goal:** Ensure **`from_port = 80`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/security/sg_http_redirect.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
