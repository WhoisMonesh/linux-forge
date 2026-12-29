# [Staging Promotion Blocker] Istio mTLS PeerAuth: exp (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: exp (mtls)** (`SE096`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-exp.yaml`
- **Validation check:** Expects **`name: exp-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-exp.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
