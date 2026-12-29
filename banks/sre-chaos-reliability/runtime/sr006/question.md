# [SEV-2 Alert] PodChaos Experiment: arch (chaos)

Automated health checks flagged **PodChaos Experiment: arch (chaos)** (`SR006`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/arch.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-arch`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/arch.yaml` and remediate the faulty directive so **`name: kill-arch`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
