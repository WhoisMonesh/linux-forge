# [Change Request] KEDA ScaledObject: geo (keda)

Production change ticket **CR-4520** requires bringing **`KEDA ScaledObject: geo (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/geo.yaml`
- **Required state:** Must enforce **`name: geo-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/geo.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
