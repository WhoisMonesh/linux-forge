# [Change Request] Crossplane Resource Claim: inv (xplane)

Production change ticket **CR-4997** requires bringing **`Crossplane Resource Claim: inv (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/inv.yaml`
- **Required state:** Must enforce **`name: inv-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/inv.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
