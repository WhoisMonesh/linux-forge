# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for nexus

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for nexus** (`CL231`).

- **Host / File:** `/opt/cloud/azure/nexus.bicep`
- **Expected baseline:** **`stgnexuslf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/nexus.bicep` without replacing the entire file with a stub.
- Restore **`stgnexuslf`** and confirm the configuration parses cleanly.
