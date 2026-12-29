# [On-Call Handoff] Crossplane Resource Claim: flow (xplane)

Previous on-call escalated **Crossplane Resource Claim: flow (xplane)** (`FI101`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/flow.yaml`
- **Goal:** Ensure **`name: flow-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/flow.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
