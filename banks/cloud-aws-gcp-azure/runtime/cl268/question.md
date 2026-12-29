# [Change Request] Cloud-Init Bootstrap User-Data for forge

Production change ticket **CR-4298** requires bringing **`Cloud-Init Bootstrap User-Data for forge`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/forge.yaml`
- **Required state:** Must enforce **`hostname: forge-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/forge.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
