# [Post-Deploy Regression] Flux Kustomization CR for omega

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for omega** (`CI188`).

- **Host / File:** `/opt/gitops/flux/omega.yaml`
- **Expected baseline:** **`name: omega`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/omega.yaml` without replacing the entire file with a stub.
- Restore **`name: omega`** and confirm the configuration parses cleanly.
