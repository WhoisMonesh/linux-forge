# OPA Admission Policy: auto (opa)

Compliance scan reported a policy violation on **`OPA Admission Policy: auto (opa)`**. A full configuration file is already staged at **`/opt/devsec/opa/auto.rego`**.

**Requirements:**
- Inspect the existing configuration in `/opt/devsec/opa/auto.rego` and remediate the misconfigured/drifted setting so that it enforces **`package auto.authz`**.
- Preserve the rest of the existing file structure and verify the change before grading.
