# [On-Call Handoff] OIDC Client Spec: key (oidc)

Previous on-call escalated **OIDC Client Spec: key (oidc)** (`IA242`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/key.json`
- **Goal:** Ensure **`key-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/key.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
