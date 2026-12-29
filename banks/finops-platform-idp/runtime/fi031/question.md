# [On-Call Handoff] Backstage Component YAML: edge (backstage)

Previous on-call escalated **Backstage Component YAML: edge (backstage)** (`FI031`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/edge.yaml`
- **Goal:** Ensure **`owner: team-edge`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/edge.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
