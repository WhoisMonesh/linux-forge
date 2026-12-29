# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for cedar

Automated health checks flagged **Azure ARM/Bicep Storage Spec for cedar** (`CL194`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/cedar.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgcedarlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/cedar.bicep` and remediate the faulty directive so **`stgcedarlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
