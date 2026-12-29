# [Change Request] Karpenter NodePool: fin (karpenter)

Production change ticket **CR-1058** requires bringing **`Karpenter NodePool: fin (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/fin.yaml`
- **Required state:** Must enforce **`name: pool-fin`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/fin.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
