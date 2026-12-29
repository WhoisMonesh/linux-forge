# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for harbor

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for harbor** (`CL213`).

- **Host / File:** `/opt/cloud/azure/harbor.bicep`
- **Expected baseline:** **`stgharborlf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/harbor.bicep` without replacing the entire file with a stub.
- Restore **`stgharborlf`** and confirm the configuration parses cleanly.
