# [Post-Deploy Regression] PodChaos Experiment: boot (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: boot (chaos)** (`SR013`).

- **Host / File:** `/opt/chaos/pod/boot.yaml`
- **Expected baseline:** **`name: kill-boot`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/boot.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-boot`** and confirm the configuration parses cleanly.
