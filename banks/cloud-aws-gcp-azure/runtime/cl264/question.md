# [SEV-2 Alert] Cloud-Init Bootstrap User-Data for ember

Automated health checks flagged **Cloud-Init Bootstrap User-Data for ember** (`CL264`) after a routine config audit.

- **Affected file:** `/opt/cloud/cloud-init/ember.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`hostname: ember-node`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cloud/cloud-init/ember.yaml` and remediate the faulty directive so **`hostname: ember-node`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
