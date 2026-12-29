# [SEV-2 Alert] dbt Analytics SQL Model: cache (dbt)

Automated health checks flagged **dbt Analytics SQL Model: cache (dbt)** (`DA139`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/cache.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.cache_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/cache.sql` and remediate the faulty directive so **`raw.cache_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
