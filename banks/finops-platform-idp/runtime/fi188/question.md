# [Post-Deploy Regression] Karpenter NodePool: adm (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: adm (karpenter)** (`FI188`).

- **Host / File:** `/opt/idp/karpenter/adm.yaml`
- **Expected baseline:** **`name: pool-adm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/adm.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-adm`** and confirm the configuration parses cleanly.
