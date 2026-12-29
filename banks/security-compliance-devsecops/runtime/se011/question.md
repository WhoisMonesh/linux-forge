# OPA Admission Policy: bill (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: bill (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/bill.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/bill.rego` and remediate the misconfigured/drifted setting so that it enforces **`package bill.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
