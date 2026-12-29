# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for cipher

Automated health checks flagged **Cloud-Init Bootstrap User-Data for cipher** (`CL255`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/cipher.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: cipher-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/cipher.yaml` and remediate the faulty directive so **`hostname: cipher-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
