# [Change Request] Error Budget Policy: chat (slo)

Production change ticket **CR-2426** requires bringing **`Error Budget Policy: chat (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/chat.yaml`
- **Required state:** Must enforce **`service: chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/chat.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
