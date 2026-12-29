# [SEV-2 Alert] Non-Root Dockerfile for python-api

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Non-Root Dockerfile for python-api** (`C003`) after a routine config audit.

- **Affected file:** `/opt/dockerfiles/python-api/Dockerfile`
- **Symptom:** Service compliance verification failed because the expected setting **`FROM python:3.12-slim`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/dockerfiles/python-api/Dockerfile` and remediate the faulty directive so **`FROM python:3.12-slim`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
