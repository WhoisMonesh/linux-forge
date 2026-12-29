# [Staging Promotion Blocker] Istio mTLS PeerAuth: alert (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: alert (mtls)** (`SE065`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-alert.yaml`
- **Validation check:** Expects **`name: alert-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-alert.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
