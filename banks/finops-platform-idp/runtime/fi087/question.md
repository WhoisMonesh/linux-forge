# [Change Request] Crossplane Resource Claim: crm (xplane)

Production change ticket **CR-9332** requires bringing **`Crossplane Resource Claim: crm (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/crm.yaml`
- **Required state:** Must enforce **`name: crm-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/crm.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
