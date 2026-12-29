# [Change Request] Cloud-Init Bootstrap User-Data for helix

Production change ticket **CR-8980** requires bringing **`Cloud-Init Bootstrap User-Data for helix`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/helix.yaml`
- **Required state:** Must enforce **`hostname: helix-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/helix.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
