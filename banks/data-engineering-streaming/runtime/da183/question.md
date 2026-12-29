# [SEV-2 Alert] dbt Analytics SQL Model: mail (dbt)

Automated health checks flagged **dbt Analytics SQL Model: mail (dbt)** (`DA183`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/mail.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.mail_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/mail.sql` and remediate the faulty directive so **`raw.mail_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
