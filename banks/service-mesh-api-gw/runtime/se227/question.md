# [On-Call Handoff] Kong Declarative Route: fw (kong)

Previous on-call escalated **Kong Declarative Route: fw (kong)** (`SE227`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/fw.yaml`
- **Goal:** Ensure **`name: fw-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/fw.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
