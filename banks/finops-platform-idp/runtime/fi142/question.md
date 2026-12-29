# [Change Request] KEDA ScaledObject: cdn (keda)

Production change ticket **CR-2334** requires bringing **`KEDA ScaledObject: cdn (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/cdn.yaml`
- **Required state:** Must enforce **`name: cdn-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/cdn.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
