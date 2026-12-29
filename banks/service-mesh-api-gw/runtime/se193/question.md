# [On-Call Handoff] Kong Declarative Route: auth (kong)

Previous on-call escalated **Kong Declarative Route: auth (kong)** (`SE193`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/auth.yaml`
- **Goal:** Ensure **`name: auth-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/auth.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
