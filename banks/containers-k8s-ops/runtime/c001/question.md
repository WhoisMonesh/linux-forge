# [SEV-2 Alert] Non-Root Dockerfile for go-api

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Non-Root Dockerfile for go-api** (`C001`) after a routine config audit.

- **Affected file:** `/opt/dockerfiles/go-api/Dockerfile`
- **Symptom:** Service compliance verification failed because the expected setting **`FROM golang:1.23-alpine`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/dockerfiles/go-api/Dockerfile` and remediate the faulty directive so **`FROM golang:1.23-alpine`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
