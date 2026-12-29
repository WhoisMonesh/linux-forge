# [On-Call Handoff] Kong Declarative Route: gw (kong)

Previous on-call escalated **Kong Declarative Route: gw (kong)** (`SE232`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/gw.yaml`
- **Goal:** Ensure **`name: gw-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/gw.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
