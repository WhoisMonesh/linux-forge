# [On-Call Handoff] Varnish Cache Backend: assets (varnish)

Previous on-call escalated **Varnish Cache Backend: assets (varnish)** (`AS285`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/varnish/vcl.d/assets.vcl`
- **Goal:** Ensure **`8785`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/varnish/vcl.d/assets.vcl` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
