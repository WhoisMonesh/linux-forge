# [Post-Deploy Regression] PodChaos Experiment: flag (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: flag (chaos)** (`SR038`).

- **Host / File:** `/opt/chaos/pod/flag.yaml`
- **Expected baseline:** **`name: kill-flag`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/flag.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-flag`** and confirm the configuration parses cleanly.
