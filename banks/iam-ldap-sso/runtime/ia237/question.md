# [On-Call Handoff] OIDC Client Spec: idx (oidc)

Previous on-call escalated **OIDC Client Spec: idx (oidc)** (`IA237`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/idx.json`
- **Goal:** Ensure **`idx-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/idx.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
