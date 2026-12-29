# [Change Request] Karpenter NodePool: arch (karpenter)

Production change ticket **CR-3420** requires bringing **`Karpenter NodePool: arch (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/arch.yaml`
- **Required state:** Must enforce **`name: pool-arch`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/arch.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
