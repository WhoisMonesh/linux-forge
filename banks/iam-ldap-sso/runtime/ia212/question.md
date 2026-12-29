# [Staging Promotion Blocker] OIDC Client Spec: cron (oidc)

Release automation paused promotion for **OIDC Client Spec: cron (oidc)** (`IA212`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/cron.json`
- **Validation check:** Expects **`cron-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/cron.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
