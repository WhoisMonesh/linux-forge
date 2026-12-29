# [Change Request] Backstage Component YAML: key (backstage)

Production change ticket **CR-6788** requires bringing **`Backstage Component YAML: key (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/key.yaml`
- **Required state:** Must enforce **`owner: team-key`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/key.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
