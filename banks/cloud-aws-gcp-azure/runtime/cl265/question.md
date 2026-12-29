# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for falcon

Automated health checks flagged **Cloud-Init Bootstrap User-Data for falcon** (`CL265`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/falcon.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: falcon-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/falcon.yaml` and remediate the faulty directive so **`hostname: falcon-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
