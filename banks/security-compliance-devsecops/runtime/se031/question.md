# OPA Admission Policy: edge (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: edge (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/edge.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/edge.rego` and remediate the misconfigured/drifted setting so that it enforces **`package edge.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
