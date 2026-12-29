# [Change Request] KEDA ScaledObject: docs (keda)

Production change ticket **CR-7715** requires bringing **`KEDA ScaledObject: docs (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/docs.yaml`
- **Required state:** Must enforce **`name: docs-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/docs.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
