# [On-Call Handoff] OIDC Client Spec: etl (oidc)

Previous on-call escalated **OIDC Client Spec: etl (oidc)** (`IA218`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keycloak/clients/etl.json`
- **Goal:** Ensure **`etl-app`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keycloak/clients/etl.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
