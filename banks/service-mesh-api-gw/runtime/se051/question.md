# [Staging Promotion Blocker] Istio VirtualService: idx (istio)

Release automation paused promotion for **Istio VirtualService: idx (istio)** (`SE051`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-idx.yaml`
- **Validation check:** Expects **`idx.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-idx.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
