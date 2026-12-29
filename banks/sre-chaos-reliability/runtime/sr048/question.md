# [SEV-2 Alert] PodChaos Experiment: hook (chaos)

Automated health checks flagged **PodChaos Experiment: hook (chaos)** (`SR048`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/hook.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-hook`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/hook.yaml` and remediate the faulty directive so **`name: kill-hook`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
