# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for oxide

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for oxide** (`CL239`).

- **Host / File:** `/opt/cloud/azure/oxide.bicep`
- **Expected baseline:** **`stgoxidelf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/oxide.bicep` without replacing the entire file with a stub.
- Restore **`stgoxidelf`** and confirm the configuration parses cleanly.
