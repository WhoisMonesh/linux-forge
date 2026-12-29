# [Compliance Audit Finding] Cloud-Init Bootstrap User-Data for glide

Internal security & reliability review raised finding **AUD-2060** for **Cloud-Init Bootstrap User-Data for glide**.

- **Evidence path:** `/opt/cloud/cloud-init/glide.yaml`
- **Control requirement:** Configuration must explicitly enforce **`hostname: glide-node`**.

**Acceptance Criteria:**
- Audit `/opt/cloud/cloud-init/glide.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
