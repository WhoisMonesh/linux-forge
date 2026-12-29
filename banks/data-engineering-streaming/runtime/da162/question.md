# [SEV-2 Alert] dbt Analytics SQL Model: flag (dbt)

Automated health checks flagged **dbt Analytics SQL Model: flag (dbt)** (`DA162`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/flag.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.flag_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/flag.sql` and remediate the faulty directive so **`raw.flag_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
