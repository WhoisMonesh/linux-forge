# [Change Request] FinOps Budget Policy: geo (finops)

Production change ticket **CR-6648** requires bringing **`FinOps Budget Policy: geo (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/geo.yaml`
- **Required state:** Must enforce **`team: geo`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/geo.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
