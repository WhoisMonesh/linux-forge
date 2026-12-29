# [Staging Promotion Blocker] OIDC Client Spec: bak (oidc)

Release automation paused promotion for **OIDC Client Spec: bak (oidc)** (`IA195`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/bak.json`
- **Validation check:** Expects **`bak-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/bak.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
