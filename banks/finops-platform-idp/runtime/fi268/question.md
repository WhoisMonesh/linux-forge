# [Change Request] FinOps Budget Policy: chat (finops)

Production change ticket **CR-9256** requires bringing **`FinOps Budget Policy: chat (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/chat.yaml`
- **Required state:** Must enforce **`team: chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/chat.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
