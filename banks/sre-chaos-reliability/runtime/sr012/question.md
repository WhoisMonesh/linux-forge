# [Post-Deploy Regression] PodChaos Experiment: blob (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: blob (chaos)** (`SR012`).

- **Host / File:** `/opt/chaos/pod/blob.yaml`
- **Expected baseline:** **`name: kill-blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/blob.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-blob`** and confirm the configuration parses cleanly.
