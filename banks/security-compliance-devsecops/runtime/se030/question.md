# OPA Admission Policy: docs (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: docs (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/docs.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/docs.rego` and remediate the misconfigured/drifted setting so that it enforces **`package docs.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
