# [On-Call Handoff] OIDC Client Spec: hook (oidc)

Previous on-call escalated **OIDC Client Spec: hook (oidc)** (`IA234`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/hook.json`
- **Goal:** Ensure **`hook-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/hook.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
