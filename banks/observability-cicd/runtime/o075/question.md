# [Compliance Audit Finding] Define SRE SLO Document: auth-latency-p95

Internal security & reliability review raised finding **AUD-7861** for **Define SRE SLO Document: auth-latency-p95**.

- **Evidence path:** `/opt/sre/slos/auth-latency-p95.md`
- **Control requirement:** Configuration must explicitly enforce **`150ms`**.

**Acceptance Criteria:**
- Audit `/opt/sre/slos/auth-latency-p95.md`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
