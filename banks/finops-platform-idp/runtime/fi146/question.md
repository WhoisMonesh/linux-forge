# [Post-Deploy Regression] KEDA ScaledObject: cli (keda)

Following the latest release window, canary verification caught a regression on **KEDA ScaledObject: cli (keda)** (`FI146`).

- **Host / File:** `/opt/idp/keda/cli.yaml`
- **Expected baseline:** **`name: cli-scale`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/keda/cli.yaml` without replacing the entire file with a stub.
- Restore **`name: cli-scale`** and confirm the configuration parses cleanly.
