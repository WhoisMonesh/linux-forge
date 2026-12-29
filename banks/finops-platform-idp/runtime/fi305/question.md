# [Change Request] FinOps Budget Policy: kiosk (finops)

Production change ticket **CR-2021** requires bringing **`FinOps Budget Policy: kiosk (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/kiosk.yaml`
- **Required state:** Must enforce **`team: kiosk`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/kiosk.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
