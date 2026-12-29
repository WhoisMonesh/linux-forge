# [SEV-2 Alert] PodChaos Experiment: cdn (chaos)

Automated health checks flagged **PodChaos Experiment: cdn (chaos)** (`SR018`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/cdn.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/cdn.yaml` and remediate the faulty directive so **`name: kill-cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
