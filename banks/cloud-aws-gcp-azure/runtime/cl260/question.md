# [Change Request] Cloud-Init Bootstrap User-Data for crown

Production change ticket **CR-9126** requires bringing **`Cloud-Init Bootstrap User-Data for crown`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/crown.yaml`
- **Required state:** Must enforce **`hostname: crown-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/crown.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
