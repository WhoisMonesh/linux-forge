# [Change Request] Cloud-Init Bootstrap User-Data for mercury

Production change ticket **CR-5327** requires bringing **`Cloud-Init Bootstrap User-Data for mercury`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/mercury.yaml`
- **Required state:** Must enforce **`hostname: mercury-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/mercury.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
