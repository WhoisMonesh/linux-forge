# [On-Call Handoff] OIDC Client Spec: form (oidc)

Previous on-call escalated **OIDC Client Spec: form (oidc)** (`IA226`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/form.json`
- **Goal:** Ensure **`form-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/form.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
