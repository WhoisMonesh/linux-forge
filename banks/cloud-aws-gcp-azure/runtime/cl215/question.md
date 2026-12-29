# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for horizon

Automated health checks flagged **Azure ARM/Bicep Storage Spec for horizon** (`CL215`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/horizon.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stghorizonlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/horizon.bicep` and remediate the faulty directive so **`stghorizonlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
