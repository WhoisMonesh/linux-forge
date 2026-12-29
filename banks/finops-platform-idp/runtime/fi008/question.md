# [Change Request] Backstage Component YAML: auto (backstage)

Production change ticket **CR-3037** requires bringing **`Backstage Component YAML: auto (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/auto.yaml`
- **Required state:** Must enforce **`owner: team-auto`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/auto.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
