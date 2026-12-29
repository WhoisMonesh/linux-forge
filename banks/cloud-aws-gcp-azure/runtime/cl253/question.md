# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for carbon

Automated health checks flagged **Cloud-Init Bootstrap User-Data for carbon** (`CL253`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/carbon.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: carbon-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/carbon.yaml` and remediate the faulty directive so **`hostname: carbon-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
