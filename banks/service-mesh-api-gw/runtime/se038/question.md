# [Staging Promotion Blocker] Istio VirtualService: flag (istio)

Release automation paused promotion for **Istio VirtualService: flag (istio)** (`SE038`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-flag.yaml`
- **Validation check:** Expects **`flag.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-flag.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
