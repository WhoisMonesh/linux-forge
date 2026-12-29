# [SEV-2 Alert] K8s StatefulSet: redis-ss

Automated health checks flagged **K8s StatefulSet: redis-ss** (`C067`) after a routine config audit.

- **Affected file:** `/opt/k8s/statefulset-redis-ss.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`kind: StatefulSet`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/k8s/statefulset-redis-ss.yaml` and remediate the faulty directive so **`kind: StatefulSet`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
