# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for kite

Internal security & reliability review raised finding **AUD-6368** for **Cloud-Init Bootstrap User-Data for kite**.

- **Evidence path:** `/opt/cloud/cloud-init/kite.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: kite-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/kite.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
