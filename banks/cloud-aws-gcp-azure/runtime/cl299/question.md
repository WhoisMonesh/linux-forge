# [Change Request] Cloud-Init Bootstrap User-Data for oxide

Production change ticket **CR-4755** requires bringing **`Cloud-Init Bootstrap User-Data for oxide`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/oxide.yaml`
- **Required state:** Must enforce **`hostname: oxide-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/oxide.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
