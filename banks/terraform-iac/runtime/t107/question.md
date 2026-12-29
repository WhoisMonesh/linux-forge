# [SEV-2 Alert] TF Security Group: Elasticsearch 9200 SG

Automated health checks flagged **TF Security Group: Elasticsearch 9200 SG** (`T107`) after a routine config audit.

- **Affected file:** `/opt/terraform/security/sg_elastic_9200.tf`
- **Symptom:** Service compliance verification failed because the expected setting **`from_port = 9200`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/terraform/security/sg_elastic_9200.tf` and remediate the faulty directive so **`from_port = 9200`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
