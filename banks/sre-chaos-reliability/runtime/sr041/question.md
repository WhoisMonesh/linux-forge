# [Post-Deploy Regression] PodChaos Experiment: fw (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: fw (chaos)** (`SR041`).

- **Host / File:** `/opt/chaos/pod/fw.yaml`
- **Expected baseline:** **`name: kill-fw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/fw.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-fw`** and confirm the configuration parses cleanly.
