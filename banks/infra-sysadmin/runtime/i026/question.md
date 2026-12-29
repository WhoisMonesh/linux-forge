# [Compliance Audit Finding] Add fstab XFS Mount Entry #06

Internal security & reliability review raised finding **AUD-9084** for **Add fstab XFS Mount Entry #06**.

- **Evidence path:** `/etc/fstab.d/mount-06.conf`
- **Control requirement:** Configuration must explicitly enforce **`/mnt/store-06`**.

**Acceptance Criteria:**
- Audit `/etc/fstab.d/mount-06.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
