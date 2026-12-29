# [On-Call Handoff] Crossplane Resource Claim: ha (xplane)

Previous on-call escalated **Crossplane Resource Claim: ha (xplane)** (`FI109`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/ha.yaml`
- **Goal:** Ensure **`name: ha-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/ha.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
