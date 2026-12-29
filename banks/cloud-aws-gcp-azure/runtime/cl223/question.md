# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for legacy

Automated health checks flagged **Azure ARM/Bicep Storage Spec for legacy** (`CL223`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/legacy.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stglegacylf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/legacy.bicep` and remediate the faulty directive so **`stglegacylf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
