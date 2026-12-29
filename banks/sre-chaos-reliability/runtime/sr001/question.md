# [Post-Deploy Regression] PodChaos Experiment: acct (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: acct (chaos)** (`SR001`).

- **Host / File:** `/opt/chaos/pod/acct.yaml`
- **Expected baseline:** **`name: kill-acct`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/acct.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-acct`** and confirm the configuration parses cleanly.
