# [On-Call Handoff] Kong Declarative Route: flow (kong)

Previous on-call escalated **Kong Declarative Route: flow (kong)** (`SE225`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/flow.yaml`
- **Goal:** Ensure **`name: flow-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/flow.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
