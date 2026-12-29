# [Staging Promotion Blocker] OIDC Client Spec: dns (oidc)

Release automation paused promotion for **OIDC Client Spec: dns (oidc)** (`IA215`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/dns.json`
- **Validation check:** Expects **`dns-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/dns.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
