# [Change Request] Systemd .path Unit: crm (path)

Production change ticket **CR-6617** requires bringing **`Systemd .path Unit: crm (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-crm.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/crm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-crm.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
