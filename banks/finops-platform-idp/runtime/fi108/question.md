# [On-Call Handoff] Crossplane Resource Claim: gw (xplane)

Previous on-call escalated **Crossplane Resource Claim: gw (xplane)** (`FI108`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/gw.yaml`
- **Goal:** Ensure **`name: gw-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/gw.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
