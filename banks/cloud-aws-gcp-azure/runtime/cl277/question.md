# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for jade

Internal security & reliability review raised finding **AUD-2217** for **Cloud-Init Bootstrap User-Data for jade**.

- **Evidence path:** `/opt/cloud/cloud-init/jade.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: jade-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/jade.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
