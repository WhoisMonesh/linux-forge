# [Change Request] FinOps Budget Policy: git (finops)

Production change ticket **CR-5521** requires bringing **`FinOps Budget Policy: git (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/git.yaml`
- **Required state:** Must enforce **`team: git`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/git.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
