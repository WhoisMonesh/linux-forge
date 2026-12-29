# [On-Call Handoff] Karpenter NodePool: dns (karpenter)

Previous on-call escalated **Karpenter NodePool: dns (karpenter)** (`FI215`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/karpenter/dns.yaml`
- **Goal:** Ensure **`name: pool-dns`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/karpenter/dns.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
