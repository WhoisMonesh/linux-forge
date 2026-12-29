# [On-Call Handoff] Karpenter NodePool: iam (karpenter)

Previous on-call escalated **Karpenter NodePool: iam (karpenter)** (`FI236`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/iam.yaml`
- **Goal:** Ensure **`name: pool-iam`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/iam.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
