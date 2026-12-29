# [Change Request] tmpfiles.d Cleanup Spec: chat (tmpfiles)

Production change ticket **CR-6865** requires bringing **`tmpfiles.d Cleanup Spec: chat (tmpfiles)`** back into baseline compliance.

- **Target config:** `/etc/tmpfiles.d/chat.conf`
- **Required state:** Must enforce **`/run/chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/tmpfiles.d/chat.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
