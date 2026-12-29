# [Change Request] Crossplane Resource Claim: evt (xplane)

Production change ticket **CR-4964** requires bringing **`Crossplane Resource Claim: evt (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/evt.yaml`
- **Required state:** Must enforce **`name: evt-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/evt.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
