# [Change Request] Systemd .path Unit: ha (path)

Production change ticket **CR-4607** requires bringing **`Systemd .path Unit: ha (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-ha.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/ha`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-ha.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
