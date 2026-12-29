# [On-Call Handoff] OIDC Client Spec: exp (oidc)

Previous on-call escalated **OIDC Client Spec: exp (oidc)** (`IA220`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/exp.json`
- **Goal:** Ensure **`exp-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/exp.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
