# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for legacy

Automated health checks flagged **Cloud-Init Bootstrap User-Data for legacy** (`CL283`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/legacy.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: legacy-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/legacy.yaml` and remediate the faulty directive so **`hostname: legacy-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
