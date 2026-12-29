# [Post-Deploy Regression] Istio VirtualService: mesh (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: mesh (istio)** (`SE061`).

- **Host / File:** `/opt/mesh/istio/vs-mesh.yaml`
- **Expected baseline:** **`mesh.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-mesh.yaml` without replacing the entire file with a stub.
- Restore **`mesh.svc.cluster.local`** and confirm the configuration parses cleanly.
