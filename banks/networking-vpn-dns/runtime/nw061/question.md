# [On-Call Handoff] CoreDNS Corefile Block for alpha.local

Previous on-call escalated **CoreDNS Corefile Block for alpha.local** (`NW061`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/coredns/conf.d/alpha.corefile`
- **Goal:** Ensure **`alpha.local:53`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/coredns/conf.d/alpha.corefile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
