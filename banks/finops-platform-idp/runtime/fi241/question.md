# [Change Request] Karpenter NodePool: job (karpenter)

Production change ticket **CR-8676** requires bringing **`Karpenter NodePool: job (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/job.yaml`
- **Required state:** Must enforce **`name: pool-job`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/job.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
