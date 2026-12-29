# [Post-Deploy Regression] PodChaos Experiment: bus (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: bus (chaos)** (`SR014`).

- **Host / File:** `/opt/chaos/pod/bus.yaml`
- **Expected baseline:** **`name: kill-bus`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/bus.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-bus`** and confirm the configuration parses cleanly.
