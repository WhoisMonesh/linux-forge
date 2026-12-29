# [Change Request] Backstage Component YAML: grpc (backstage)

Production change ticket **CR-9821** requires bringing **`Backstage Component YAML: grpc (backstage)`** back into baseline compliance.

- **Target config:** `/opt/idp/backstage/grpc.yaml`
- **Required state:** Must enforce **`owner: team-grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/backstage/grpc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
