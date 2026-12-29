# [Change Request] Crossplane Resource Claim: mesh (xplane)

Production change ticket **CR-3734** requires bringing **`Crossplane Resource Claim: mesh (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/mesh.yaml`
- **Required state:** Must enforce **`name: mesh-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/mesh.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
