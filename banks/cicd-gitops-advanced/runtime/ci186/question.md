# [Post-Deploy Regression] Flux Kustomization CR for zeta

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for zeta** (`CI186`).

- **Host / File:** `/opt/gitops/flux/zeta.yaml`
- **Expected baseline:** **`name: zeta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/zeta.yaml` without replacing the entire file with a stub.
- Restore **`name: zeta`** and confirm the configuration parses cleanly.
