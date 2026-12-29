# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for atlas

Automated health checks flagged **Azure ARM/Bicep Storage Spec for atlas** (`CL190`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/atlas.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgatlaslf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/atlas.bicep` and remediate the faulty directive so **`stgatlaslf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
