# [Post-Deploy Regression] Flux Kustomization CR for harbor

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for harbor** (`CI213`).

- **Host / File:** `/opt/gitops/flux/harbor.yaml`
- **Expected baseline:** **`name: harbor`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/harbor.yaml` without replacing the entire file with a stub.
- Restore **`name: harbor`** and confirm the configuration parses cleanly.
