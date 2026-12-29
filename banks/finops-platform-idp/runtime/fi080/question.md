# [On-Call Handoff] Crossplane Resource Claim: cdn (xplane)

Previous on-call escalated **Crossplane Resource Claim: cdn (xplane)** (`FI080`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/cdn.yaml`
- **Goal:** Ensure **`name: cdn-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/cdn.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
