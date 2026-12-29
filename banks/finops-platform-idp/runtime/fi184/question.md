# [Change Request] KEDA ScaledObject: map (keda)

Production change ticket **CR-2395** requires bringing **`KEDA ScaledObject: map (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/map.yaml`
- **Required state:** Must enforce **`name: map-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/map.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
