# [SEV-2 Alert] Non-Root Dockerfile for ruby-worker

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Non-Root Dockerfile for ruby-worker** (`C007`) after a routine config audit.

- **Affected file:** `/opt/dockerfiles/ruby-worker/Dockerfile`
- **Symptom:** Service compliance verification failed because the expected setting **`FROM ruby:3.3-alpine`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/dockerfiles/ruby-worker/Dockerfile` and remediate the faulty directive so **`FROM ruby:3.3-alpine`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
