# OPA Admission Policy: app (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: app (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/app.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/app.rego` and remediate the misconfigured/drifted setting so that it enforces **`package app.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
