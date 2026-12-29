# [Post-Deploy Regression] Istio VirtualService: mail (istio)

Following the latest release window, canary verification caught a regression on **Istio VirtualService: mail (istio)** (`SE059`).

- **Host / File:** `/opt/mesh/istio/vs-mail.yaml`
- **Expected baseline:** **`mail.svc.cluster.local`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/istio/vs-mail.yaml` without replacing the entire file with a stub.
- Restore **`mail.svc.cluster.local`** and confirm the configuration parses cleanly.
