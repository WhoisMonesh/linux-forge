# [Post-Deploy Regression] PodChaos Experiment: cache (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: cache (chaos)** (`SR015`).

- **Host / File:** `/opt/chaos/pod/cache.yaml`
- **Expected baseline:** **`name: kill-cache`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/cache.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-cache`** and confirm the configuration parses cleanly.
