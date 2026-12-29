# [On-Call Handoff] Kong Declarative Route: boot (kong)

Previous on-call escalated **Kong Declarative Route: boot (kong)** (`SE199`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/boot.yaml`
- **Goal:** Ensure **`name: boot-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/boot.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
