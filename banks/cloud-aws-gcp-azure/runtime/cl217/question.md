# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for jade

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for jade** (`CL217`).

- **Host / File:** `/opt/cloud/azure/jade.bicep`
- **Expected baseline:** **`stgjadelf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/jade.bicep` without replacing the entire file with a stub.
- Restore **`stgjadelf`** and confirm the configuration parses cleanly.
