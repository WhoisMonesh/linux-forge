# [On-Call Handoff] CoreDNS Corefile Block for oxide.local

Previous on-call escalated **CoreDNS Corefile Block for oxide.local** (`NW119`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/coredns/conf.d/oxide.corefile`
- **Goal:** Ensure **`oxide.local:53`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/coredns/conf.d/oxide.corefile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
