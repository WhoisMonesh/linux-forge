# [Change Request] Cloud-Init Bootstrap User-Data for omega

Production change ticket **CR-5181** requires bringing **`Cloud-Init Bootstrap User-Data for omega`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/omega.yaml`
- **Required state:** Must enforce **`hostname: omega-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/omega.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
