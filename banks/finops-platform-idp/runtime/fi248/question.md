# [Post-Deploy Regression] Karpenter NodePool: meta (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: meta (karpenter)** (`FI248`).

- **Host / File:** `/opt/idp/karpenter/meta.yaml`
- **Expected baseline:** **`name: pool-meta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/meta.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-meta`** and confirm the configuration parses cleanly.
