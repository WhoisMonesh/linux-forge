# [SEV-2 Alert] PodChaos Experiment: exp (chaos)

Automated health checks flagged **PodChaos Experiment: exp (chaos)** (`SR034`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/exp.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-exp`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/exp.yaml` and remediate the faulty directive so **`name: kill-exp`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
