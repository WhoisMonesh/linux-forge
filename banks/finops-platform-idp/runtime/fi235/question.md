# [On-Call Handoff] Karpenter NodePool: hr (karpenter)

Previous on-call escalated **Karpenter NodePool: hr (karpenter)** (`FI235`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/hr.yaml`
- **Goal:** Ensure **`name: pool-hr`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/hr.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
