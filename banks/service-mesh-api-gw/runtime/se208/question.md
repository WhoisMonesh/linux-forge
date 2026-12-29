# [On-Call Handoff] Kong Declarative Route: cli (kong)

Previous on-call escalated **Kong Declarative Route: cli (kong)** (`SE208`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/cli.yaml`
- **Goal:** Ensure **`name: cli-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/cli.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
