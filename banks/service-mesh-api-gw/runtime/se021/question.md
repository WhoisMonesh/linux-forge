# [Post-Deploy Regression] Istio VirtualService: ci (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: ci (istio)** (`SE021`).

- **Host / File:** `/opt/mesh/istio/vs-ci.yaml`
- **Expected baseline:** **`ci.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-ci.yaml` without replacing the entire file with a stub.
- Restore **`ci.svc.cluster.local`** and confirm the configuration parses cleanly.
