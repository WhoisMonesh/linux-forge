# [On-Call Handoff] OIDC Client Spec: flow (oidc)

Previous on-call escalated **OIDC Client Spec: flow (oidc)** (`IA225`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/flow.json`
- **Goal:** Ensure **`flow-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/flow.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
