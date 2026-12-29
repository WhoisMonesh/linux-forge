# [Staging Promotion Blocker] Istio mTLS PeerAuth: api (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: api (mtls)** (`SE066`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-api.yaml`
- **Validation check:** Expects **`name: api-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-api.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
