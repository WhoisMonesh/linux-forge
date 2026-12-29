# [On-Call Handoff] Kong Declarative Route: adm (kong)

Previous on-call escalated **Kong Declarative Route: adm (kong)** (`SE188`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/adm.yaml`
- **Goal:** Ensure **`name: adm-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/adm.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
