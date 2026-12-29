# [Change Request] Kong Declarative Route: chat (kong)

Production change ticket **CR-7854** requires bringing **`Kong Declarative Route: chat (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/chat.yaml`
- **Required state:** Must enforce **`name: chat-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/chat.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
