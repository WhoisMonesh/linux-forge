# [Staging Promotion Blocker] Istio mTLS PeerAuth: auto (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: auto (mtls)** (`SE070`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-auto.yaml`
- **Validation check:** Expects **`name: auto-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-auto.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
