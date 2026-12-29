# [Post-Deploy Regression] PodChaos Experiment: app (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: app (chaos)** (`SR005`).

- **Host / File:** `/opt/chaos/pod/app.yaml`
- **Expected baseline:** **`name: kill-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/app.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-app`** and confirm the configuration parses cleanly.
