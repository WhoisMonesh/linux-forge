# [On-Call Handoff] Crossplane Resource Claim: key (xplane)

Previous on-call escalated **Crossplane Resource Claim: key (xplane)** (`FI118`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/key.yaml`
- **Goal:** Ensure **`name: key-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/key.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
