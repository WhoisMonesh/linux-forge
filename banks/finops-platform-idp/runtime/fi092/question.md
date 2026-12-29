# [On-Call Handoff] Crossplane Resource Claim: docs (xplane)

Previous on-call escalated **Crossplane Resource Claim: docs (xplane)** (`FI092`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/docs.yaml`
- **Goal:** Ensure **`name: docs-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/docs.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
