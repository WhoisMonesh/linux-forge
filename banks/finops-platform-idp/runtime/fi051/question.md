# [Change Request] Backstage Component YAML: idx (backstage)

Production change ticket **CR-3319** requires bringing **`Backstage Component YAML: idx (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/idx.yaml`
- **Required state:** Must enforce **`owner: team-idx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/idx.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
