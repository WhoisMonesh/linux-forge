# [Staging Promotion Blocker] Istio VirtualService: blob (istio)

Release automation paused promotion for **Istio VirtualService: blob (istio)** (`SE012`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-blob.yaml`
- **Validation check:** Expects **`blob.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-blob.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
