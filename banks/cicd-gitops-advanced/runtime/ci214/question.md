# [Post-Deploy Regression] Flux Kustomization CR for helix

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for helix** (`CI214`).

- **Host / File:** `/opt/gitops/flux/helix.yaml`
- **Expected baseline:** **`name: helix`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/helix.yaml` without replacing the entire file with a stub.
- Restore **`name: helix`** and confirm the configuration parses cleanly.
