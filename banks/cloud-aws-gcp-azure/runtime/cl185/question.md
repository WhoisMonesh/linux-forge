# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for epsilon

Automated health checks flagged **Azure ARM/Bicep Storage Spec for epsilon** (`CL185`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/epsilon.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgepsilonlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/epsilon.bicep` and remediate the faulty directive so **`stgepsilonlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
