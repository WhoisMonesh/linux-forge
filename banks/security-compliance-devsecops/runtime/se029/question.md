# OPA Admission Policy: dns (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: dns (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/dns.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/dns.rego` and remediate the misconfigured/drifted setting so that it enforces **`package dns.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
