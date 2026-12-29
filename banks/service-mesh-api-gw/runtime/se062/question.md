# [Staging Promotion Blocker] Istio VirtualService: meta (istio)

Release automation paused promotion for **Istio VirtualService: meta (istio)** (`SE062`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-meta.yaml`
- **Validation check:** Expects **`meta.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-meta.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
