# OPA Admission Policy: cache (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: cache (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/cache.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/cache.rego` and remediate the misconfigured/drifted setting so that it enforces **`package cache.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
