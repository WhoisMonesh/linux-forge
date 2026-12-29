# [Change Request] Backstage Component YAML: alert (backstage)

Production change ticket **CR-4783** requires bringing **`Backstage Component YAML: alert (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/alert.yaml`
- **Required state:** Must enforce **`owner: team-alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/alert.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
