# [Change Request] Crossplane Resource Claim: fin (xplane)

Production change ticket **CR-2123** requires bringing **`Crossplane Resource Claim: fin (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/fin.yaml`
- **Required state:** Must enforce **`name: fin-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/fin.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
