# [Change Request] Crossplane Resource Claim: cron (xplane)

Production change ticket **CR-5578** requires bringing **`Crossplane Resource Claim: cron (xplane)`** back into baseline compliance.

- **Target config:** `/opt/idp/crossplane/cron.yaml`
- **Required state:** Must enforce **`name: cron-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/crossplane/cron.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
