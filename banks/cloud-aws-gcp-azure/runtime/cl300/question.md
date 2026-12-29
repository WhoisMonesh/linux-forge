# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for peak

Internal security & reliability review raised finding **AUD-1047** for **Cloud-Init Bootstrap User-Data for peak**.

- **Evidence path:** `/opt/cloud/cloud-init/peak.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: peak-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/peak.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
