# [Change Request] FinOps Budget Policy: flow (finops)

Production change ticket **CR-4298** requires bringing **`FinOps Budget Policy: flow (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/flow.yaml`
- **Required state:** Must enforce **`team: flow`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/flow.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
