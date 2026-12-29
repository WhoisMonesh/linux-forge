# [On-Call Handoff] TF Security Group: Consul Mesh SG

Previous on-call escalated **TF Security Group: Consul Mesh SG** (`T101`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/security/sg_consul_mesh.tf`
- **Goal:** Ensure **`from_port = 8500`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/security/sg_consul_mesh.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
