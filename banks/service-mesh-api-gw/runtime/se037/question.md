# [Staging Promotion Blocker] Istio VirtualService: fin (istio)

Release automation paused promotion for **Istio VirtualService: fin (istio)** (`SE037`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-fin.yaml`
- **Validation check:** Expects **`fin.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-fin.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
