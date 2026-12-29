# [Staging Promotion Blocker] Istio mTLS PeerAuth: idx (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: idx (mtls)** (`SE113`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-idx.yaml`
- **Validation check:** Expects **`name: idx-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-idx.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
