# [On-Call Handoff] Crossplane Resource Claim: bus (xplane)

Previous on-call escalated **Crossplane Resource Claim: bus (xplane)** (`FI076`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/bus.yaml`
- **Goal:** Ensure **`name: bus-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/bus.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
