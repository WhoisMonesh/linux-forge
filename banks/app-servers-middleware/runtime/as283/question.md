# [On-Call Handoff] Varnish Cache Backend: analytics (varnish)

Previous on-call escalated **Varnish Cache Backend: analytics (varnish)** (`AS283`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/varnish/vcl.d/analytics.vcl`
- **Goal:** Ensure **`8783`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/varnish/vcl.d/analytics.vcl` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
