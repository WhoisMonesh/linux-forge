# [Change Request] Backstage Component YAML: flag (backstage)

Production change ticket **CR-2381** requires bringing **`Backstage Component YAML: flag (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/flag.yaml`
- **Required state:** Must enforce **`owner: team-flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/flag.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
