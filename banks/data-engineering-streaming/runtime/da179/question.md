# [SEV-2 Alert] dbt Analytics SQL Model: job (dbt)

Automated health checks flagged **dbt Analytics SQL Model: job (dbt)** (`DA179`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/job.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.job_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/job.sql` and remediate the faulty directive so **`raw.job_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
