# [Change Request] Cloud-Init Bootstrap User-Data for matrix

Production change ticket **CR-8267** requires bringing **`Cloud-Init Bootstrap User-Data for matrix`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/matrix.yaml`
- **Required state:** Must enforce **`hostname: matrix-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/matrix.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
