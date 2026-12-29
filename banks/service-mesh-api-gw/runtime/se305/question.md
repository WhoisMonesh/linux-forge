# [On-Call Handoff] APISIX Upstream Spec: kiosk (apisix)

Previous on-call escalated **APISIX Upstream Spec: kiosk (apisix)** (`SE305`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/apisix/upstreams/kiosk.yaml`
- **Goal:** Ensure **`id: kiosk-up`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/apisix/upstreams/kiosk.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
