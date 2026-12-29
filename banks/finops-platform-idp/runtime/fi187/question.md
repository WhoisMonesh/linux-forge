# [Change Request] Karpenter NodePool: acct (karpenter)

Production change ticket **CR-4473** requires bringing **`Karpenter NodePool: acct (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/acct.yaml`
- **Required state:** Must enforce **`name: pool-acct`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/acct.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
