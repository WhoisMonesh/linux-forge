# [On-Call Handoff] Backstage Component YAML: hook (backstage)

Previous on-call escalated **Backstage Component YAML: hook (backstage)** (`FI048`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/hook.yaml`
- **Goal:** Ensure **`owner: team-hook`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/hook.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
