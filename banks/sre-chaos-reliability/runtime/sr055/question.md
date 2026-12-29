# [SEV-2 Alert] PodChaos Experiment: job (chaos)

Automated health checks flagged **PodChaos Experiment: job (chaos)** (`SR055`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/job.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-job`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/job.yaml` and remediate the faulty directive so **`name: kill-job`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
