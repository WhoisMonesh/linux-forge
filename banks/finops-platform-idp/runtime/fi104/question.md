# [On-Call Handoff] Crossplane Resource Claim: geo (xplane)

Previous on-call escalated **Crossplane Resource Claim: geo (xplane)** (`FI104`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/geo.yaml`
- **Goal:** Ensure **`name: geo-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/geo.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
