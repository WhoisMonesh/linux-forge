# [SEV-2 Alert] Crossplane Resource Claim: cli (xplane)

Automated health checks flagged **Crossplane Resource Claim: cli (xplane)** (`FI084`) after a routine config audit.

- **Affected file:** `/opt/idp/crossplane/cli.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: cli-db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/crossplane/cli.yaml` and remediate the faulty directive so **`name: cli-db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
