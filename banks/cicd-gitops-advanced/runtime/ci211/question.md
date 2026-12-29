# [Post-Deploy Regression] Flux Kustomization CR for glide

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for glide** (`CI211`).

- **Host / File:** `/opt/gitops/flux/glide.yaml`
- **Expected baseline:** **`name: glide`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/glide.yaml` without replacing the entire file with a stub.
- Restore **`name: glide`** and confirm the configuration parses cleanly.
