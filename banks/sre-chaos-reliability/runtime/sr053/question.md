# [SEV-2 Alert] PodChaos Experiment: ing (chaos)

Automated health checks flagged **PodChaos Experiment: ing (chaos)** (`SR053`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/ing.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-ing`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/ing.yaml` and remediate the faulty directive so **`name: kill-ing`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
