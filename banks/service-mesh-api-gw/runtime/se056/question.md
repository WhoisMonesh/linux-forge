# [Post-Deploy Regression] Istio VirtualService: key (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: key (istio)** (`SE056`).

- **Host / File:** `/opt/mesh/istio/vs-key.yaml`
- **Expected baseline:** **`key.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-key.yaml` without replacing the entire file with a stub.
- Restore **`key.svc.cluster.local`** and confirm the configuration parses cleanly.
