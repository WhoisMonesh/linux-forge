# [Staging Promotion Blocker] OIDC Client Spec: kiosk (oidc)

Release automation paused promotion for **OIDC Client Spec: kiosk (oidc)** (`IA243`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/kiosk.json`
- **Validation check:** Expects **`kiosk-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/kiosk.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
