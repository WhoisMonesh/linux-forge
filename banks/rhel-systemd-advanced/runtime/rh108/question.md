# [Change Request] Systemd .path Unit: gw (path)

Production change ticket **CR-3974** requires bringing **`Systemd .path Unit: gw (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-gw.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/gw`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-gw.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
