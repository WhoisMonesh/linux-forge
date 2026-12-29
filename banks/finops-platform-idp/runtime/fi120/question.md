# [On-Call Handoff] Crossplane Resource Claim: log (xplane)

Previous on-call escalated **Crossplane Resource Claim: log (xplane)** (`FI120`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/log.yaml`
- **Goal:** Ensure **`name: log-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/log.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
