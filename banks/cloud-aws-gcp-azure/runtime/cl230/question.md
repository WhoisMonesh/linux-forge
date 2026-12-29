# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for meteor

Automated health checks flagged **Azure ARM/Bicep Storage Spec for meteor** (`CL230`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/meteor.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgmeteorlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/meteor.bicep` and remediate the faulty directive so **`stgmeteorlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
