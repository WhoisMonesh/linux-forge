# [Post-Deploy Regression] Karpenter NodePool: cli (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: cli (karpenter)** (`FI208`).

- **Host / File:** `/opt/idp/karpenter/cli.yaml`
- **Expected baseline:** **`name: pool-cli`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/cli.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-cli`** and confirm the configuration parses cleanly.
