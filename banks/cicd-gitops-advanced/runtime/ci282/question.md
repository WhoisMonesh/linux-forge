# [Post-Deploy Regression] Trivy Security Gate Config for lattice

Following the latest release window, canary verification caught a regression on **Trivy Security Gate Config for lattice** (`CI282`).

- **Host / File:** `/opt/gitops/trivy/lattice.yaml`
- **Expected baseline:** **`scan target: lattice`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/trivy/lattice.yaml` without replacing the entire file with a stub.
- Restore **`scan target: lattice`** and confirm the configuration parses cleanly.
