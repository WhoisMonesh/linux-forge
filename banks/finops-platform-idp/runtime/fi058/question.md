# [Change Request] Backstage Component YAML: log (backstage)

Production change ticket **CR-9410** requires bringing **`Backstage Component YAML: log (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/log.yaml`
- **Required state:** Must enforce **`owner: team-log`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/log.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
