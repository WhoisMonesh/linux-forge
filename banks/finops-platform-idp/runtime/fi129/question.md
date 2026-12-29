# [Change Request] KEDA ScaledObject: app (keda)

Production change ticket **CR-4700** requires bringing **`KEDA ScaledObject: app (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/app.yaml`
- **Required state:** Must enforce **`name: app-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/app.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
