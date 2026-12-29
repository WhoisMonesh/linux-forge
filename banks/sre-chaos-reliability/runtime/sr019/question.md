# [SEV-2 Alert] PodChaos Experiment: cert (chaos)

Automated health checks flagged **PodChaos Experiment: cert (chaos)** (`SR019`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/cert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-cert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/cert.yaml` and remediate the faulty directive so **`name: kill-cert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
