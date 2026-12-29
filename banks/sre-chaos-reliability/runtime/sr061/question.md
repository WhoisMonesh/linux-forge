# [SEV-2 Alert] PodChaos Experiment: mesh (chaos)

Automated health checks flagged **PodChaos Experiment: mesh (chaos)** (`SR061`) after a routine config audit.

- **Affected file:** `/opt/chaos/pod/mesh.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: kill-mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/chaos/pod/mesh.yaml` and remediate the faulty directive so **`name: kill-mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
