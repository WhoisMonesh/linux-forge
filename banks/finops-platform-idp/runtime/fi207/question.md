# [On-Call Handoff] Karpenter NodePool: ci (karpenter)

Previous on-call escalated **Karpenter NodePool: ci (karpenter)** (`FI207`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/ci.yaml`
- **Goal:** Ensure **`name: pool-ci`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/ci.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
