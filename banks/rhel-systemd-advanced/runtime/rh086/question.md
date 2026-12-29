# [Change Request] Systemd .path Unit: core (path)

Production change ticket **CR-3069** requires bringing **`Systemd .path Unit: core (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-core.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/core`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-core.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
