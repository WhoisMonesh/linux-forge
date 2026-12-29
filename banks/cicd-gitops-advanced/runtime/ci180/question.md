# [Post-Deploy Regression] Argo CD Application CR for peak

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for peak** (`CI180`).

- **Host / File:** `/opt/gitops/argocd/peak.yaml`
- **Expected baseline:** **`name: peak`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/peak.yaml` without replacing the entire file with a stub.
- Restore **`name: peak`** and confirm the configuration parses cleanly.
