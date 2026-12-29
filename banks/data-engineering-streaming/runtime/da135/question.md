# [SEV-2 Alert] dbt Analytics SQL Model: bill (dbt)

Automated health checks flagged **dbt Analytics SQL Model: bill (dbt)** (`DA135`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/bill.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.bill_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/bill.sql` and remediate the faulty directive so **`raw.bill_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
