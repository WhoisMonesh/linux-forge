# [Staging Promotion Blocker] Istio mTLS PeerAuth: cron (mtls)

Release automation paused promotion for **Istio mTLS PeerAuth: cron (mtls)** (`SE088`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/mtls/pa-cron.yaml`
- **Validation check:** Expects **`name: cron-strict`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/mtls/pa-cron.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
