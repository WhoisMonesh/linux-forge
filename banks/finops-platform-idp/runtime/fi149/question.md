# [Change Request] KEDA ScaledObject: crm (keda)

Production change ticket **CR-3055** requires bringing **`KEDA ScaledObject: crm (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/crm.yaml`
- **Required state:** Must enforce **`name: crm-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/crm.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
