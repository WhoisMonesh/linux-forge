# [Post-Deploy Regression] Istio VirtualService: etl (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: etl (istio)** (`SE032`).

- **Host / File:** `/opt/mesh/istio/vs-etl.yaml`
- **Expected baseline:** **`etl.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-etl.yaml` without replacing the entire file with a stub.
- Restore **`etl.svc.cluster.local`** and confirm the configuration parses cleanly.
