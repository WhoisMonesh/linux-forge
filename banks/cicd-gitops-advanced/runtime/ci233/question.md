# [Post-Deploy Regression] Flux Kustomization CR for node

Following the latest release window, canary verification caught a regression on **Flux Kustomization CR for node** (`CI233`).

- **Host / File:** `/opt/gitops/flux/node.yaml`
- **Expected baseline:** **`name: node`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/flux/node.yaml` without replacing the entire file with a stub.
- Restore **`name: node`** and confirm the configuration parses cleanly.
