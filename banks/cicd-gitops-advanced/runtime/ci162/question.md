# [Post-Deploy Regression] Argo CD Application CR for lattice

Following the latest release window, canary verification caught a regression on **Argo CD Application CR for lattice** (`CI162`).

- **Host / File:** `/opt/gitops/argocd/lattice.yaml`
- **Expected baseline:** **`name: lattice`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/argocd/lattice.yaml` without replacing the entire file with a stub.
- Restore **`name: lattice`** and confirm the configuration parses cleanly.
