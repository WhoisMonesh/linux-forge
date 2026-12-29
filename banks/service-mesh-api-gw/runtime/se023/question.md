# [Staging Promotion Blocker] Istio VirtualService: cms (istio)

Release automation paused promotion for **Istio VirtualService: cms (istio)** (`SE023`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-cms.yaml`
- **Validation check:** Expects **`cms.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-cms.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
