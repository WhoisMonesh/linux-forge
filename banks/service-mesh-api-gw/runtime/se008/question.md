# [Staging Promotion Blocker] Istio VirtualService: auto (istio)

Release automation paused promotion for **Istio VirtualService: auto (istio)** (`SE008`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-auto.yaml`
- **Validation check:** Expects **`auto.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-auto.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
