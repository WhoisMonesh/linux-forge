# [Change Request] Karpenter NodePool: auto (karpenter)

Production change ticket **CR-8618** requires bringing **`Karpenter NodePool: auto (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/auto.yaml`
- **Required state:** Must enforce **`name: pool-auto`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/auto.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
