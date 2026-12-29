# OPA Admission Policy: db (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: db (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/db.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/db.rego` and remediate the misconfigured/drifted setting so that it enforces **`package db.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
