# [On-Call Handoff] Kong Declarative Route: file (kong)

Previous on-call escalated **Kong Declarative Route: file (kong)** (`SE222`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/file.yaml`
- **Goal:** Ensure **`name: file-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/file.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
