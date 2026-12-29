# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for peak

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for peak** (`CL240`).

- **Host / File:** `/opt/cloud/azure/peak.bicep`
- **Expected baseline:** **`stgpeaklf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/peak.bicep` without replacing the entire file with a stub.
- Restore **`stgpeaklf`** and confirm the configuration parses cleanly.
