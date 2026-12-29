# [On-Call Handoff] Karpenter NodePool: bill (karpenter)

Previous on-call escalated **Karpenter NodePool: bill (karpenter)** (`FI197`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/bill.yaml`
- **Goal:** Ensure **`name: pool-bill`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/bill.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
