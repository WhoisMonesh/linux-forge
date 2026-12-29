# [Staging Promotion Blocker] OIDC Client Spec: fw (oidc)

Release automation paused promotion for **OIDC Client Spec: fw (oidc)** (`IA227`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/fw.json`
- **Validation check:** Expects **`fw-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/fw.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
