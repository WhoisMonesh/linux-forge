# [Change Request] Karpenter NodePool: data (karpenter)

Production change ticket **CR-3776** requires bringing **`Karpenter NodePool: data (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/data.yaml`
- **Required state:** Must enforce **`name: pool-data`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/data.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
