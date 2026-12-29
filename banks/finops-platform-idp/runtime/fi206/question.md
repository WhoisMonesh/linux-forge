# [Change Request] Karpenter NodePool: chat (karpenter)

Production change ticket **CR-2283** requires bringing **`Karpenter NodePool: chat (karpenter)`** back into baseline compliance.

- **Target config:** `/opt/idp/karpenter/chat.yaml`
- **Required state:** Must enforce **`name: pool-chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/karpenter/chat.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
