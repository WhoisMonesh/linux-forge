# [On-Call Handoff] OIDC Client Spec: ing (oidc)

Previous on-call escalated **OIDC Client Spec: ing (oidc)** (`IA239`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/ing.json`
- **Goal:** Ensure **`ing-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/ing.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
