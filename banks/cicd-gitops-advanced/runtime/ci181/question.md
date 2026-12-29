# [Post-Deploy Regression] Flux Kustomization CR for alpha

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for alpha** (`CI181`).

- **Host / File:** `/opt/gitops/flux/alpha.yaml`
- **Expected baseline:** **`name: alpha`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/alpha.yaml` without replacing the entire file with a stub.
- Restore **`name: alpha`** and confirm the configuration parses cleanly.
