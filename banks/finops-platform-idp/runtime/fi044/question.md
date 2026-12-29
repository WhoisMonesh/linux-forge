# [Change Request] Backstage Component YAML: gql (backstage)

Production change ticket **CR-4499** requires bringing **`Backstage Component YAML: gql (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/gql.yaml`
- **Required state:** Must enforce **`owner: team-gql`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/gql.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
