# [Post-Deploy Regression] Istio VirtualService: fed (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: fed (istio)** (`SE035`).

- **Host / File:** `/opt/mesh/istio/vs-fed.yaml`
- **Expected baseline:** **`fed.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-fed.yaml` without replacing the entire file with a stub.
- Restore **`fed.svc.cluster.local`** and confirm the configuration parses cleanly.
