# [Post-Deploy Regression] PodChaos Experiment: fed (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: fed (chaos)** (`SR035`).

- **Host / File:** `/opt/chaos/pod/fed.yaml`
- **Expected baseline:** **`name: kill-fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/fed.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-fed`** and confirm the configuration parses cleanly.
