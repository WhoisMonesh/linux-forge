# [Change Request] KEDA ScaledObject: blob (keda)

Production change ticket **CR-1927** requires bringing **`KEDA ScaledObject: blob (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/blob.yaml`
- **Required state:** Must enforce **`name: blob-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/blob.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
