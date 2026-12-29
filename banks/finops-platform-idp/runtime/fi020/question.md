# [Change Request] Backstage Component YAML: chat (backstage)

Production change ticket **CR-1832** requires bringing **`Backstage Component YAML: chat (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/chat.yaml`
- **Required state:** Must enforce **`owner: team-chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/chat.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
