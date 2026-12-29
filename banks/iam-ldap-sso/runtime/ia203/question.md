# [Staging Promotion Blocker] OIDC Client Spec: cart (oidc)

Release automation paused promotion for **OIDC Client Spec: cart (oidc)** (`IA203`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/keycloak/clients/cart.json`
- **Validation check:** Expects **`cart-app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/keycloak/clients/cart.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
