# [On-Call Handoff] Varnish Cache Backend: catalog (varnish)

Previous on-call escalated **Varnish Cache Backend: catalog (varnish)** (`AS292`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/varnish/vcl.d/catalog.vcl`
- **Goal:** Ensure **`8792`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/varnish/vcl.d/catalog.vcl` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
