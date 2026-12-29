# [Post-Deploy Regression] Istio VirtualService: flow (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: flow (istio)** (`SE039`).

- **Host / File:** `/opt/mesh/istio/vs-flow.yaml`
- **Expected baseline:** **`flow.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-flow.yaml` without replacing the entire file with a stub.
- Restore **`flow.svc.cluster.local`** and confirm the configuration parses cleanly.
