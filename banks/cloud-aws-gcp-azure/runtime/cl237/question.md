# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for orbit

Automated health checks flagged **Azure ARM/Bicep Storage Spec for orbit** (`CL237`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/orbit.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgorbitlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/orbit.bicep` and remediate the faulty directive so **`stgorbitlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
