# [Post-Deploy Regression] Flux Kustomization CR for mercury

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for mercury** (`CI228`).

- **Host / File:** `/opt/gitops/flux/mercury.yaml`
- **Expected baseline:** **`name: mercury`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/mercury.yaml` without replacing the entire file with a stub.
- Restore **`name: mercury`** and confirm the configuration parses cleanly.
