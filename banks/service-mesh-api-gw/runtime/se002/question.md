# [Post-Deploy Regression] Istio VirtualService: adm (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: adm (istio)** (`SE002`).

- **Host / File:** `/opt/mesh/istio/vs-adm.yaml`
- **Expected baseline:** **`adm.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-adm.yaml` without replacing the entire file with a stub.
- Restore **`adm.svc.cluster.local`** and confirm the configuration parses cleanly.
