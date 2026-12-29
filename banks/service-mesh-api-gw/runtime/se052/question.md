# [Staging Promotion Blocker] Istio VirtualService: img (istio)

Release automation paused promotion for **Istio VirtualService: img (istio)** (`SE052`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-img.yaml`
- **Validation check:** Expects **`img.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-img.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
