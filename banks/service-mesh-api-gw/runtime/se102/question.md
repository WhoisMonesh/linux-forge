# [Staging Promotion Blocker] Istio mTLS PeerAuth: form (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: form (mtls)** (`SE102`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-form.yaml`
- **Validation check:** Expects **`name: form-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-form.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
