# [SEV-2 Alert] dbt Analytics SQL Model: git (dbt)

Automated health checks flagged **dbt Analytics SQL Model: git (dbt)** (`DA167`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/git.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.git_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/git.sql` and remediate the faulty directive so **`raw.git_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
