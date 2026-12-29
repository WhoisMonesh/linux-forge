# [Post-Deploy Regression] Azure ARM/Bicep Storage Spec for mesh

Following the latest release window, canary verification caught a regression on **Azure ARM/Bicep Storage Spec for mesh** (`CL229`).

- **Host / File:** `/opt/cloud/azure/mesh.bicep`
- **Expected baseline:** **`stgmeshlf`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cloud/azure/mesh.bicep` without replacing the entire file with a stub.
- Restore **`stgmeshlf`** and confirm the configuration parses cleanly.
