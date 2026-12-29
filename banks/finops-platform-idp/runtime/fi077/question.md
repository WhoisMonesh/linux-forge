# [On-Call Handoff] Crossplane Resource Claim: cache (xplane)

Previous on-call escalated **Crossplane Resource Claim: cache (xplane)** (`FI077`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/cache.yaml`
- **Goal:** Ensure **`name: cache-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/cache.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
