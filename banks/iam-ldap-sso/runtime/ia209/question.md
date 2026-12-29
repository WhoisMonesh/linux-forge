# [On-Call Handoff] OIDC Client Spec: cms (oidc)

Previous on-call escalated **OIDC Client Spec: cms (oidc)** (`IA209`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/cms.json`
- **Goal:** Ensure **`cms-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/cms.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
