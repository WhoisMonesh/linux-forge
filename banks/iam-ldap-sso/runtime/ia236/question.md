# [Staging Promotion Blocker] OIDC Client Spec: iam (oidc)

Release automation paused promotion for **OIDC Client Spec: iam (oidc)** (`IA236`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/iam.json`
- **Validation check:** Expects **`iam-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/iam.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
