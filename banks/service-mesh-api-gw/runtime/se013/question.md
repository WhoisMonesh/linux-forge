# [Staging Promotion Blocker] Istio VirtualService: boot (istio)

Release automation paused promotion for **Istio VirtualService: boot (istio)** (`SE013`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-boot.yaml`
- **Validation check:** Expects **`boot.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-boot.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
