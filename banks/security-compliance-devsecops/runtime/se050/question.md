# OPA Admission Policy: iam (opa)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`OPA Admission Policy: iam (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/iam.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/iam.rego` and remediate the misconfigured/drifted setting so that it enforces **`package iam.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
