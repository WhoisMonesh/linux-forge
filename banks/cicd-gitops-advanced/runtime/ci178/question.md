# [Post-Deploy Regression] Argo CD Application CR for origin

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for origin** (`CI178`).

- **Host / File:** `/opt/gitops/argocd/origin.yaml`
- **Expected baseline:** **`name: origin`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/origin.yaml` without replacing the entire file with a stub.
- Restore **`name: origin`** and confirm the configuration parses cleanly.
