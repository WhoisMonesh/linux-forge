# [Post-Deploy Regression] PodChaos Experiment: img (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: img (chaos)** (`SR052`).

- **Host / File:** `/opt/chaos/pod/img.yaml`
- **Expected baseline:** **`name: kill-img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/img.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-img`** and confirm the configuration parses cleanly.
