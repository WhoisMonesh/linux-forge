# [SEV-2 Alert] dbt Analytics SQL Model: auto (dbt)

Automated health checks flagged **dbt Analytics SQL Model: auto (dbt)** (`DA132`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/auto.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.auto_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/auto.sql` and remediate the faulty directive so **`raw.auto_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
