# [Change Request] Cloud-Init Bootstrap User-Data for echo

Production change ticket **CR-7321** requires bringing **`Cloud-Init Bootstrap User-Data for echo`** back into baseline compliance.

- **Target config:** `/opt/cloud/cloud-init/echo.yaml`
- **Required state:** Must enforce **`hostname: echo-node`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/cloud/cloud-init/echo.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
