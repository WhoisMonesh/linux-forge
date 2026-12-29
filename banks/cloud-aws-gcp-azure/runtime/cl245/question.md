# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for epsilon

Automated health checks flagged **Cloud-Init Bootstrap User-Data for epsilon** (`CL245`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/epsilon.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: epsilon-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/epsilon.yaml` and remediate the faulty directive so **`hostname: epsilon-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
