# OPA Admission Policy: img (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: img (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/img.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/img.rego` and remediate the misconfigured/drifted setting so that it enforces **`package img.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
