# [Post-Deploy Regression] PodChaos Experiment: adm (chaos)

Following the latest release window, canary verification caught a regression on **PodChaos Experiment: adm (chaos)** (`SR002`).

- **Host / File:** `/opt/chaos/pod/adm.yaml`
- **Expected baseline:** **`name: kill-adm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/chaos/pod/adm.yaml` without replacing the entire file with a stub.
- Restore **`name: kill-adm`** and confirm the configuration parses cleanly.
