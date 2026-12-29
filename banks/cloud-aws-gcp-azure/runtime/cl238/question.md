# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for origin

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for origin** (`CL238`).

- **Host / File:** `/opt/cloud/azure/origin.bicep`
- **Expected baseline:** **`stgoriginlf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/origin.bicep` without replacing the entire file with a stub.
- Restore **`stgoriginlf`** and confirm the configuration parses cleanly.
