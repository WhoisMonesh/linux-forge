# [On-Call Handoff] Crossplane Resource Claim: idx (xplane)

Previous on-call escalated **Crossplane Resource Claim: idx (xplane)** (`FI113`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/idx.yaml`
- **Goal:** Ensure **`name: idx-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/idx.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
