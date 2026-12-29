# [On-Call Handoff] Backstage Component YAML: boot (backstage)

Previous on-call escalated **Backstage Component YAML: boot (backstage)** (`FI013`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/boot.yaml`
- **Goal:** Ensure **`owner: team-boot`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/boot.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
