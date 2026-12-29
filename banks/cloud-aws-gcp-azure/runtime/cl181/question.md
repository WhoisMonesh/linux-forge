# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for alpha

Automated health checks flagged **Azure ARM/Bicep Storage Spec for alpha** (`CL181`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/alpha.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgalphalf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/alpha.bicep` and remediate the faulty directive so **`stgalphalf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
