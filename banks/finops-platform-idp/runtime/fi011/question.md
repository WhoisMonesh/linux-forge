# [Change Request] Backstage Component YAML: bill (backstage)

Production change ticket **CR-7582** requires bringing **`Backstage Component YAML: bill (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/bill.yaml`
- **Required state:** Must enforce **`owner: team-bill`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/bill.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
