# [On-Call Handoff] Backstage Component YAML: arch (backstage)

Previous on-call escalated **Backstage Component YAML: arch (backstage)** (`FI006`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/arch.yaml`
- **Goal:** Ensure **`owner: team-arch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/arch.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
