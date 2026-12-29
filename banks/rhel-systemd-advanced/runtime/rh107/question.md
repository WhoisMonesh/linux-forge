# [Change Request] Systemd .path Unit: grpc (path)

Production change ticket **CR-2881** requires bringing **`Systemd .path Unit: grpc (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-grpc.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-grpc.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
