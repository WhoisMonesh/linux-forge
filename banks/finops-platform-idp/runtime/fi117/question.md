# [Change Request] Crossplane Resource Claim: job (xplane)

Production change ticket **CR-4477** requires bringing **`Crossplane Resource Claim: job (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/job.yaml`
- **Required state:** Must enforce **`name: job-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/job.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
