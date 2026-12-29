# [Post-Deploy Regression] Karpenter NodePool: etl (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: etl (karpenter)** (`FI218`).

- **Host / File:** `/opt/idp/karpenter/etl.yaml`
- **Expected baseline:** **`name: pool-etl`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/etl.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-etl`** and confirm the configuration parses cleanly.
