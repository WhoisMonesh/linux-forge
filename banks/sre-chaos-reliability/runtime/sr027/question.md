# [SEV-2 Alert] PodChaos Experiment: data (chaos)

Automated health checks flagged **PodChaos Experiment: data (chaos)** (`SR027`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/data.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/data.yaml` and remediate the faulty directive so **`name: kill-data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
