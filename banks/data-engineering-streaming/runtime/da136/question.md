# [SEV-2 Alert] dbt Analytics SQL Model: blob (dbt)

Automated health checks flagged **dbt Analytics SQL Model: blob (dbt)** (`DA136`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/blob.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.blob_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/blob.sql` and remediate the faulty directive so **`raw.blob_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
