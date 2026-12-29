# [Post-Deploy Regression] PodChaos Experiment: edge (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: edge (chaos)** (`SR031`).

- **Host / File:** `/opt/chaos/pod/edge.yaml`
- **Expected baseline:** **`name: kill-edge`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/edge.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-edge`** and confirm the configuration parses cleanly.
