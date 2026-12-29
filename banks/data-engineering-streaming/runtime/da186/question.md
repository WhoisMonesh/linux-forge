# [SEV-2 Alert] dbt Analytics SQL Model: meta (dbt)

Automated health checks flagged **dbt Analytics SQL Model: meta (dbt)** (`DA186`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/meta.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.meta_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/meta.sql` and remediate the faulty directive so **`raw.meta_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
