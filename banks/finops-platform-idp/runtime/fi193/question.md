# [Change Request] Karpenter NodePool: auth (karpenter)

Production change ticket **CR-5915** requires bringing **`Karpenter NodePool: auth (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/auth.yaml`
- **Required state:** Must enforce **`name: pool-auth`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/auth.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
