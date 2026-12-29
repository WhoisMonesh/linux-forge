# [SEV-2 Alert] PodChaos Experiment: etl (chaos)

Automated health checks flagged **PodChaos Experiment: etl (chaos)** (`SR032`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/etl.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-etl`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/etl.yaml` and remediate the faulty directive so **`name: kill-etl`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
