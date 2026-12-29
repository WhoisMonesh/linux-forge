# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for omega

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for omega** (`CL188`).

- **Host / File:** `/opt/cloud/azure/omega.bicep`
- **Expected baseline:** **`stgomegalf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/omega.bicep` without replacing the entire file with a stub.
- Restore **`stgomegalf`** and confirm the configuration parses cleanly.
