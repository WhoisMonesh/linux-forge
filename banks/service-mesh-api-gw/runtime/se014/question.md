# [Staging Promotion Blocker] Istio VirtualService: bus (istio)

Release automation paused promotion for **Istio VirtualService: bus (istio)** (`SE014`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-bus.yaml`
- **Validation check:** Expects **`bus.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-bus.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
