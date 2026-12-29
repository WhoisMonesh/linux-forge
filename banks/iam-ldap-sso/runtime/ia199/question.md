# [On-Call Handoff] OIDC Client Spec: boot (oidc)

Previous on-call escalated **OIDC Client Spec: boot (oidc)** (`IA199`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/boot.json`
- **Goal:** Ensure **`boot-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/boot.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
