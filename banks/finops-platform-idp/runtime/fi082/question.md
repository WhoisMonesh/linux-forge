# [SEV-2 Alert] Crossplane Resource Claim: chat (xplane)

Automated health checks flagged **Crossplane Resource Claim: chat (xplane)** (`FI082`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/chat.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: chat-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/chat.yaml` and remediate the faulty directive so **`name: chat-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
