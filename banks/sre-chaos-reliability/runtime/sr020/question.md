# [SEV-2 Alert] PodChaos Experiment: chat (chaos)

Automated health checks flagged **PodChaos Experiment: chat (chaos)** (`SR020`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/chat.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-chat`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/chat.yaml` and remediate the faulty directive so **`name: kill-chat`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
