# [Staging Promotion Blocker] Istio VirtualService: app (istio)

Release automation paused promotion for **Istio VirtualService: app (istio)** (`SE005`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/mesh/istio/vs-app.yaml`
- **Validation check:** Expects **`app.svc.cluster.local`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/mesh/istio/vs-app.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
