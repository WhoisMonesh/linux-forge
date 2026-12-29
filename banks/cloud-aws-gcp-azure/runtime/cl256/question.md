# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for cloud

Internal security & reliability review raised finding **AUD-2063** for **Cloud-Init Bootstrap User-Data for cloud**.

- **Evidence path:** `/opt/cloud/cloud-init/cloud.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: cloud-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/cloud.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
