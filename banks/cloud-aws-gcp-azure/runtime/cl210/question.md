# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for fusion

Automated health checks flagged **Azure ARM/Bicep Storage Spec for fusion** (`CL210`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/fusion.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgfusionlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/fusion.bicep` and remediate the faulty directive so **`stgfusionlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
