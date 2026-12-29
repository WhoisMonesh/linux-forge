# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for apex

Automated health checks flagged **Cloud-Init Bootstrap User-Data for apex** (`CL249`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/apex.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: apex-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/apex.yaml` and remediate the faulty directive so **`hostname: apex-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
