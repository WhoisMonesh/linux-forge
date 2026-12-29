# [SEV-2 Alert] PodChaos Experiment: git (chaos)

Automated health checks flagged **PodChaos Experiment: git (chaos)** (`SR043`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/git.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-git`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/git.yaml` and remediate the faulty directive so **`name: kill-git`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
