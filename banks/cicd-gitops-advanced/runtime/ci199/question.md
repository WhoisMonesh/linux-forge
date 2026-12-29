# [Post-Deploy Regression] Flux Kustomization CR for core

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for core** (`CI199`).

- **Host / File:** `/opt/gitops/flux/core.yaml`
- **Expected baseline:** **`name: core`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/core.yaml` without replacing the entire file with a stub.
- Restore **`name: core`** and confirm the configuration parses cleanly.
