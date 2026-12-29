# [On-Call Handoff] Crossplane Resource Claim: api (xplane)

Previous on-call escalated **Crossplane Resource Claim: api (xplane)** (`FI066`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/api.yaml`
- **Goal:** Ensure **`name: api-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/api.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
