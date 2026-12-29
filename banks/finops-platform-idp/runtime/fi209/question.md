# [Change Request] Karpenter NodePool: cms (karpenter)

Production change ticket **CR-9829** requires bringing **`Karpenter NodePool: cms (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/cms.yaml`
- **Required state:** Must enforce **`name: pool-cms`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/cms.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
