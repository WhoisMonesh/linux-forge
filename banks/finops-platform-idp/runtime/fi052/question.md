# [Change Request] Backstage Component YAML: img (backstage)

Production change ticket **CR-5362** requires bringing **`Backstage Component YAML: img (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/img.yaml`
- **Required state:** Must enforce **`owner: team-img`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/img.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
