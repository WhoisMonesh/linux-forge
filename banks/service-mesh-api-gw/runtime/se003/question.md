# [Post-Deploy Regression] Istio VirtualService: alert (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: alert (istio)** (`SE003`).

- **Host / File:** `/opt/mesh/istio/vs-alert.yaml`
- **Expected baseline:** **`alert.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-alert.yaml` without replacing the entire file with a stub.
- Restore **`alert.svc.cluster.local`** and confirm the configuration parses cleanly.
