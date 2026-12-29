# [Post-Deploy Regression] Karpenter NodePool: cron (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: cron (karpenter)** (`FI212`).

- **Host / File:** `/opt/idp/karpenter/cron.yaml`
- **Expected baseline:** **`name: pool-cron`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/cron.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-cron`** and confirm the configuration parses cleanly.
