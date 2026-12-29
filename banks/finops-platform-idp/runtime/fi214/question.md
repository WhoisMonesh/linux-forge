# [Post-Deploy Regression] Karpenter NodePool: db (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: db (karpenter)** (`FI214`).

- **Host / File:** `/opt/idp/karpenter/db.yaml`
- **Expected baseline:** **`name: pool-db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/db.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-db`** and confirm the configuration parses cleanly.
