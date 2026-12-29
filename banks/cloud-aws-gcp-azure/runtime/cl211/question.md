# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for glide

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for glide** (`CL211`).

- **Host / File:** `/opt/cloud/azure/glide.bicep`
- **Expected baseline:** **`stgglidelf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/glide.bicep` without replacing the entire file with a stub.
- Restore **`stgglidelf`** and confirm the configuration parses cleanly.
