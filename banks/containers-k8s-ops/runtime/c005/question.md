# [Compliance Audit Finding] Non-Root Dockerfile for java-svc

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-1770** for **Non-Root Dockerfile for java-svc**.

- **Evidence path:** `/opt/dockerfiles/java-svc/Dockerfile`
- **Control requirement:** Configuration must explicitly enforce **`FROM eclipse-temurin:21-jre-alpine`**.

**Acceptance Criteria:**
- Audit `/opt/dockerfiles/java-svc/Dockerfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
