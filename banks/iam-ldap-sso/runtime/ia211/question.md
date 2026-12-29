# [Staging Promotion Blocker] OIDC Client Spec: crm (oidc)

Release automation paused promotion for **OIDC Client Spec: crm (oidc)** (`IA211`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/crm.json`
- **Validation check:** Expects **`crm-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/crm.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
