# [Post-Deploy Regression] Istio VirtualService: arch (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: arch (istio)** (`SE006`).

- **Host / File:** `/opt/mesh/istio/vs-arch.yaml`
- **Expected baseline:** **`arch.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-arch.yaml` without replacing the entire file with a stub.
- Restore **`arch.svc.cluster.local`** and confirm the configuration parses cleanly.
