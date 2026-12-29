# [Change Request] FinOps Budget Policy: dns (finops)

Production change ticket **CR-2519** requires bringing **`FinOps Budget Policy: dns (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/dns.yaml`
- **Required state:** Must enforce **`team: dns`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/dns.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
