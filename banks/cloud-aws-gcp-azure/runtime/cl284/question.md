# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for lens

Internal security & reliability review raised finding **AUD-8316** for **Cloud-Init Bootstrap User-Data for lens**.

- **Evidence path:** `/opt/cloud/cloud-init/lens.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: lens-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/lens.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
