# OPA Admission Policy: api (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: api (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/api.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/api.rego` and remediate the misconfigured/drifted setting so that it enforces **`package api.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
