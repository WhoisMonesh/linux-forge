# OPA Admission Policy: key (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: key (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/key.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/key.rego` and remediate the misconfigured/drifted setting so that it enforces **`package key.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
