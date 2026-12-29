# [Post-Deploy Regression] Flux Kustomization CR for fusion

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for fusion** (`CI210`).

- **Host / File:** `/opt/gitops/flux/fusion.yaml`
- **Expected baseline:** **`name: fusion`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/fusion.yaml` without replacing the entire file with a stub.
- Restore **`name: fusion`** and confirm the configuration parses cleanly.
