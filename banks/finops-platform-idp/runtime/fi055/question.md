# [On-Call Handoff] Backstage Component YAML: job (backstage)

Previous on-call escalated **Backstage Component YAML: job (backstage)** (`FI055`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/job.yaml`
- **Goal:** Ensure **`owner: team-job`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/job.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
