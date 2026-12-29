# [Change Request] Cloud-Init Bootstrap User-Data for nexus

Production change ticket **CR-7842** requires bringing **`Cloud-Init Bootstrap User-Data for nexus`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/nexus.yaml`
- **Required state:** Must enforce **`hostname: nexus-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/nexus.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
