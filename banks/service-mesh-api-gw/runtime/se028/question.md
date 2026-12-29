# [Post-Deploy Regression] Istio VirtualService: db (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: db (istio)** (`SE028`).

- **Host / File:** `/opt/mesh/istio/vs-db.yaml`
- **Expected baseline:** **`db.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-db.yaml` without replacing the entire file with a stub.
- Restore **`db.svc.cluster.local`** and confirm the configuration parses cleanly.
