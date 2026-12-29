# [SEV-2 Alert] Azure ARM/Bicep Storage Spec for kite

Automated health checks flagged **Azure ARM/Bicep Storage Spec for kite** (`CL220`) after a routine config audit.

- **Affected file:** `/opt/cloud/azure/kite.bicep`
- **Symptom:** Service compliance verification failed because the expected setting **`stgkitelf`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/azure/kite.bicep` and remediate the faulty directive so **`stgkitelf`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
