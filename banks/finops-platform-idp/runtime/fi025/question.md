# [Change Request] Backstage Component YAML: crm (backstage)

Production change ticket **CR-2851** requires bringing **`Backstage Component YAML: crm (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/crm.yaml`
- **Required state:** Must enforce **`owner: team-crm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/crm.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
