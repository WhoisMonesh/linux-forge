# [SEV-2 Alert] dbt Analytics SQL Model: edge (dbt)

Automated health checks flagged **dbt Analytics SQL Model: edge (dbt)** (`DA155`) after a routine config audit.

- **Affected file:** `/opt/data/dbt/models/edge.sql`
- **Symptom:** Service compliance verification failed because the expected setting **`raw.edge_events`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/dbt/models/edge.sql` and remediate the faulty directive so **`raw.edge_events`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
