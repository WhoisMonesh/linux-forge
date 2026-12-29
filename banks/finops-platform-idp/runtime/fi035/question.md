# [Change Request] Backstage Component YAML: fed (backstage)

Production change ticket **CR-7110** requires bringing **`Backstage Component YAML: fed (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/fed.yaml`
- **Required state:** Must enforce **`owner: team-fed`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/fed.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
