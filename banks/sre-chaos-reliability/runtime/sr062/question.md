# [SEV-2 Alert] PodChaos Experiment: meta (chaos)

Automated health checks flagged **PodChaos Experiment: meta (chaos)** (`SR062`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/meta.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-meta`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/meta.yaml` and remediate the faulty directive so **`name: kill-meta`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
