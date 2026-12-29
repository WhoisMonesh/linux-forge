# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for beta

Internal security & reliability review raised finding **AUD-3737** for **Cloud-Init Bootstrap User-Data for beta**.

- **Evidence path:** `/opt/cloud/cloud-init/beta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: beta-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/beta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
