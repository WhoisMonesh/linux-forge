# [Change Request] Karpenter NodePool: img (karpenter)

Production change ticket **CR-9776** requires bringing **`Karpenter NodePool: img (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/img.yaml`
- **Required state:** Must enforce **`name: pool-img`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/img.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
