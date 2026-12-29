# OPA Admission Policy: chat (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: chat (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/chat.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/chat.rego` and remediate the misconfigured/drifted setting so that it enforces **`package chat.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
