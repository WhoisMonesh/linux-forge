# [Post-Deploy Regression] Istio VirtualService: git (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: git (istio)** (`SE043`).

- **Host / File:** `/opt/mesh/istio/vs-git.yaml`
- **Expected baseline:** **`git.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-git.yaml` without replacing the entire file with a stub.
- Restore **`git.svc.cluster.local`** and confirm the configuration parses cleanly.
