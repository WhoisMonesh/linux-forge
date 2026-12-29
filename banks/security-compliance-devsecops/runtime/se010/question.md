# OPA Admission Policy: batch (opa)

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Compliance scan reported a policy violation on **`OPA Admission Policy: batch (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/batch.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/batch.rego` and remediate the misconfigured/drifted setting so that it enforces **`package batch.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
