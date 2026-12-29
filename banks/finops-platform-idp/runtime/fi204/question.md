# [On-Call Handoff] Karpenter NodePool: cdn (karpenter)

Previous on-call escalated **Karpenter NodePool: cdn (karpenter)** (`FI204`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/cdn.yaml`
- **Goal:** Ensure **`name: pool-cdn`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/cdn.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
