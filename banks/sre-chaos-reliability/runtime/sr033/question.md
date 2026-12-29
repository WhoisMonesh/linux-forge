# [SEV-2 Alert] PodChaos Experiment: evt (chaos)

Automated health checks flagged **PodChaos Experiment: evt (chaos)** (`SR033`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/evt.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-evt`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/evt.yaml` and remediate the faulty directive so **`name: kill-evt`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
