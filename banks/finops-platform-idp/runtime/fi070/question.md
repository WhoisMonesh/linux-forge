# [On-Call Handoff] Crossplane Resource Claim: auto (xplane)

Previous on-call escalated **Crossplane Resource Claim: auto (xplane)** (`FI070`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/auto.yaml`
- **Goal:** Ensure **`name: auto-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/auto.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
