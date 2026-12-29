# [SEV-2 Alert] dbt Analytics SQL Model: ci (dbt)

Automated health checks flagged **dbt Analytics SQL Model: ci (dbt)** (`DA145`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/ci.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.ci_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/ci.sql` and remediate the faulty directive so **`raw.ci_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
