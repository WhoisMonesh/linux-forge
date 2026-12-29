# [Change Request] FinOps Budget Policy: fw (finops)

Production change ticket **CR-6758** requires bringing **`FinOps Budget Policy: fw (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/fw.yaml`
- **Required state:** Must enforce **`team: fw`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/fw.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
