# [Change Request] Non-Root Dockerfile for dotnet-api

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-7973** requires bringing **`Non-Root Dockerfile for dotnet-api`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/dotnet-api/Dockerfile`
- **Required state:** Must enforce **`FROM mcr.microsoft.com/dotnet/aspnet:8.0`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/dotnet-api/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
