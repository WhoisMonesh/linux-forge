# [On-Call Handoff] Karpenter NodePool: mesh (karpenter)

Previous on-call escalated **Karpenter NodePool: mesh (karpenter)** (`FI247`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/mesh.yaml`
- **Goal:** Ensure **`name: pool-mesh`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/mesh.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
