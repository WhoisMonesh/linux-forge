# [Staging Promotion Blocker] Istio mTLS PeerAuth: ing (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: ing (mtls)** (`SE115`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-ing.yaml`
- **Validation check:** Expects **`name: ing-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-ing.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
