# [On-Call Handoff] Backstage Component YAML: batch (backstage)

Previous on-call escalated **Backstage Component YAML: batch (backstage)** (`FI010`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/batch.yaml`
- **Goal:** Ensure **`owner: team-batch`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/batch.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
