# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for nova

Automated health checks flagged **Cloud-Init Bootstrap User-Data for nova** (`CL294`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/nova.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: nova-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/nova.yaml` and remediate the faulty directive so **`hostname: nova-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
