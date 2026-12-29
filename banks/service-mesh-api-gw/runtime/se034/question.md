# [Post-Deploy Regression] Istio VirtualService: exp (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: exp (istio)** (`SE034`).

- **Host / File:** `/opt/mesh/istio/vs-exp.yaml`
- **Expected baseline:** **`exp.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-exp.yaml` without replacing the entire file with a stub.
- Restore **`exp.svc.cluster.local`** and confirm the configuration parses cleanly.
