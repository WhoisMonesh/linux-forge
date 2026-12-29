# [On-Call Handoff] Karpenter NodePool: ing (karpenter)

Previous on-call escalated **Karpenter NodePool: ing (karpenter)** (`FI239`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/ing.yaml`
- **Goal:** Ensure **`name: pool-ing`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/ing.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
