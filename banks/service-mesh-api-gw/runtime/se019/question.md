# [Post-Deploy Regression] Istio VirtualService: cert (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: cert (istio)** (`SE019`).

- **Host / File:** `/opt/mesh/istio/vs-cert.yaml`
- **Expected baseline:** **`cert.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-cert.yaml` without replacing the entire file with a stub.
- Restore **`cert.svc.cluster.local`** and confirm the configuration parses cleanly.
