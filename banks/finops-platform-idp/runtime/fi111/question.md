# [Change Request] Crossplane Resource Claim: hr (xplane)

Production change ticket **CR-1020** requires bringing **`Crossplane Resource Claim: hr (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/hr.yaml`
- **Required state:** Must enforce **`name: hr-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/hr.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
