# [On-Call Handoff] Backstage Component YAML: flow (backstage)

Previous on-call escalated **Backstage Component YAML: flow (backstage)** (`FI039`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/flow.yaml`
- **Goal:** Ensure **`owner: team-flow`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/flow.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
