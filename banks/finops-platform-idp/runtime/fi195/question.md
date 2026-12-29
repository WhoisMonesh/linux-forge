# [Change Request] Karpenter NodePool: bak (karpenter)

Production change ticket **CR-1265** requires bringing **`Karpenter NodePool: bak (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/bak.yaml`
- **Required state:** Must enforce **`name: pool-bak`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/bak.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
