# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for drift

Automated health checks flagged **Azure ARM/Bicep Storage Spec for drift** (`CL201`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/drift.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgdriftlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/drift.bicep` and remediate the faulty directive so **`stgdriftlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
