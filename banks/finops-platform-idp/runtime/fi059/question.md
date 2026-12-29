# [On-Call Handoff] Backstage Component YAML: mail (backstage)

Previous on-call escalated **Backstage Component YAML: mail (backstage)** (`FI059`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/backstage/mail.yaml`
- **Goal:** Ensure **`owner: team-mail`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/backstage/mail.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
