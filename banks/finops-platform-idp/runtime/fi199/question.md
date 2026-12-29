# [Change Request] Karpenter NodePool: boot (karpenter)

Production change ticket **CR-5377** requires bringing **`Karpenter NodePool: boot (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/boot.yaml`
- **Required state:** Must enforce **`name: pool-boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/boot.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
