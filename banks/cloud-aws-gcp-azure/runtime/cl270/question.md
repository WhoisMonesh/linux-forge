# [Change Request] Cloud-Init Bootstrap User-Data for fusion

Production change ticket **CR-7321** requires bringing **`Cloud-Init Bootstrap User-Data for fusion`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/fusion.yaml`
- **Required state:** Must enforce **`hostname: fusion-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/fusion.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
