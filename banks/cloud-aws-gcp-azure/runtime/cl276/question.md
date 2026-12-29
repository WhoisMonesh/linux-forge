# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for iron

Internal security & reliability review raised finding **AUD-7166** for **Cloud-Init Bootstrap User-Data for iron**.

- **Evidence path:** `/opt/cloud/cloud-init/iron.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: iron-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/iron.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
