# [On-Call Handoff] OIDC Client Spec: calc (oidc)

Previous on-call escalated **OIDC Client Spec: calc (oidc)** (`IA202`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/calc.json`
- **Goal:** Ensure **`calc-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/calc.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
