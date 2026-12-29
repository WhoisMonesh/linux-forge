# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for oasis

Automated health checks flagged **Cloud-Init Bootstrap User-Data for oasis** (`CL295`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/oasis.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: oasis-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/oasis.yaml` and remediate the faulty directive so **`hostname: oasis-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
