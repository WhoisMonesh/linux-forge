# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for comet

Automated health checks flagged **Azure ARM/Bicep Storage Spec for comet** (`CL198`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/comet.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgcometlf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/comet.bicep` and remediate the faulty directive so **`stgcometlf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
