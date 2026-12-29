# [Change Request] KEDA ScaledObject: mail (keda)

Production change ticket **CR-1285** requires bringing **`KEDA ScaledObject: mail (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/mail.yaml`
- **Required state:** Must enforce **`name: mail-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/mail.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
