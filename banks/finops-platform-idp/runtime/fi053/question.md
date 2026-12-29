# [Change Request] Backstage Component YAML: ing (backstage)

Production change ticket **CR-5648** requires bringing **`Backstage Component YAML: ing (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/ing.yaml`
- **Required state:** Must enforce **`owner: team-ing`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/ing.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
