# [Post-Deploy Regression] Flux Kustomization CR for matrix

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for matrix** (`CI226`).

- **Host / File:** `/opt/gitops/flux/matrix.yaml`
- **Expected baseline:** **`name: matrix`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/matrix.yaml` without replacing the entire file with a stub.
- Restore **`name: matrix`** and confirm the configuration parses cleanly.
