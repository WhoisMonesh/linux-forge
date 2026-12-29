# [On-Call Handoff] OIDC Client Spec: ci (oidc)

Previous on-call escalated **OIDC Client Spec: ci (oidc)** (`IA207`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/ci.json`
- **Goal:** Ensure **`ci-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/ci.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
